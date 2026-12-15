# Adds performance exclusions for the launcher, the game and the editor.
#
# Windows Defender path exclusions and the Windows Search indexing policy both
# live in machine wide settings, so this script must run elevated.  Huorong
# (sold here as Lenovo Anti-Virus) has no supported command line switch; the
# script prints the manual steps for its trust zone at the end.
#
# Run ApplyExclusions.cmd (it asks for elevation) or:
#   powershell -NoProfile -ExecutionPolicy Bypass -File AddExclusions.ps1
param(
    [switch]$CoreOnly,
    [switch]$NoRestartSearch
)

$ErrorActionPreference = 'Stop'

function Write-Step([string]$text) { Write-Host $text }
function Write-Warn([string]$text) { Write-Host $text -ForegroundColor Yellow }

$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$principal = New-Object Security.Principal.WindowsPrincipal($identity)
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host '需要管理员权限。请右键 ApplyExclusions.cmd，选择“以管理员身份运行”。' -ForegroundColor Red
    exit 2
}

$transcript = Join-Path $env:TEMP 'PCLHomeExclusions.log'
try { Start-Transcript -Path $transcript -Force | Out-Null } catch { }

# Core paths: the launcher, the selected game folder and the editor itself.
$paths = New-Object System.Collections.Generic.List[string]
foreach ($p in @(
    'D:\PCL-CE',
    'C:\Users\qhad\Downloads\新建文件夹',
    'C:\Users\qhad\AppData\Local\Programs\Trae CN',
    'C:\Users\qhad\AppData\Roaming\Trae CN',
    'C:\Users\qhad\.trae-cn'
)) { [void]$paths.Add($p) }

# Trae CN workspaces found in its workspace storage.  These are the folders
# its language server and file watcher keep scanning.
if (-not $CoreOnly) {
    foreach ($p in @(
        'C:\Users\qhad\Documents\默认项目',
        'C:\Users\qhad\Documents\trae_projects',
        'C:\Users\qhad\Desktop\UserScript-master',
        'C:\Users\qhad\Downloads\mod',
        'D:\mod',
        'D:\Trae',
        'D:\trae-gzq'
    )) { [void]$paths.Add($p) }
}

$paths = @($paths | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -Unique)
if ($paths.Count -eq 0) {
    Write-Warn '没有找到可排除的目录。'
    exit 1
}

Write-Step '将处理以下目录：'
foreach ($p in $paths) { Write-Step ('  ' + $p) }
Write-Step ''

# ==== Windows Defender ====
$defenderDone = $false
try {
    $status = Get-MpComputerStatus -ErrorAction Stop
    if ($status.AMServiceEnabled) {
        foreach ($p in $paths) {
            try {
                Add-MpPreference -ExclusionPath $p -ErrorAction Stop
                Write-Step ('[Defender] 已排除 ' + $p)
            } catch {
                Write-Warn ('[Defender] 跳过 ' + $p + '：' + $_.Exception.Message)
            }
        }
        $defenderDone = $true
    }
} catch { }
if (-not $defenderDone) {
    Write-Warn '[Defender] 服务不可用或已被其他安全软件接管，跳过 Defender 排除项。'
}

# ==== Windows Search ====
# Policy list: HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search\
# PreventIndexingCertainPaths, values 1, 2, 3 ... as REG_SZ paths.  This is the
# documented "Prevent indexing certain paths" policy, not a private format.
$searchKey = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search\PreventIndexingCertainPaths'
$searchDone = $false
try {
    if (-not (Test-Path -LiteralPath $searchKey)) {
        [void](New-Item -Path $searchKey -Force)
    }
    $item = Get-Item -LiteralPath $searchKey
    $names = @($item.Property | Where-Object { $_ -match '^\d+$' })
    $max = 0
    foreach ($n in $names) {
        $v = 0
        if ([int]::TryParse([string]$n, [ref]$v) -and $v -gt $max) { $max = $v }
    }
    $existing = New-Object System.Collections.Generic.List[string]
    foreach ($n in $names) {
        try { [void]$existing.Add([string](Get-ItemPropertyValue -LiteralPath $searchKey -Name $n)) } catch { }
    }
    foreach ($p in $paths) {
        if ($existing.Contains($p)) {
            Write-Step ('[Search] 已存在 ' + $p)
            continue
        }
        $max = $max + 1
        Set-ItemProperty -LiteralPath $searchKey -Name ([string]$max) -Value $p -Type String
        [void]$existing.Add($p)
        Write-Step ('[Search] 已排除 ' + $p)
    }
    $searchDone = $true
} catch {
    Write-Warn ('[Search] 写入索引排除项失败：' + $_.Exception.Message)
}
if ($searchDone -and -not $NoRestartSearch) {
    try {
        Restart-Service -Name WSearch -Force -ErrorAction Stop
        Write-Step '[Search] 已重启 Windows Search 服务'
    } catch {
        Write-Warn ('[Search] 服务重启失败，下次重启电脑后生效：' + $_.Exception.Message)
    }
}

Write-Step ''
Write-Step '火绒（Lenovo Anti-Virus）没有可用的命令行接口，需要手动添加：'
Write-Step '  1. 打开火绒安全软件。'
Write-Step '  2. 进入“防护中心” -> “信任区”。'
Write-Step '  3. 把上面列出的目录逐个添加到信任区。'
Write-Step ''
Write-Step '完成。'
try { Stop-Transcript | Out-Null } catch { }
