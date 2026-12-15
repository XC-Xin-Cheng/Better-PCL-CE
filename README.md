# PCL 自定义主页与 PCL CE 修改版（支持 PCL2 / PCL CE）

![PCL 自定义主页](src/icon.png)

本项目包含两部分：

- **PCL2 / PCL CE 自定义主页安装器**：为 PCL2 和 PCL CE 一键安装同一套自定义主页，图形界面，支持 15 种语言，安装器语言会同步决定主页语言。
- **PCL CE 2.15.1 修改版二次分发包**：基于 PCL CE 2.15.1 源码修改的自包含启动器，内置“更多功能主页”，并带有管理员身份启动确认、临时红色主题和改进的多实例关闭等增强功能。

> 修改版是第三方二次分发，不是 PCL 或 PCL CE 官方发布的版本，与官方无关。

## 下载

最新版本见 [GitHub Releases](https://github.com/XC-Xin-Cheng/Better-PCL-CE/releases/latest)。发布页提供：

| 文件 | 说明 |
| --- | --- |
| `PCL.Homepage.Installer.CE.Supported.exe` | 图形界面安装器，双击即可运行 |
| `PCL.Homepage.Installer.CE.Supported.UserGuide.txt` | 安装器使用说明 |
| `PCL.Homepage.Installer.CE.Supported.zip` | 一键安装包，包含 EXE 和使用说明 |
| `PCL2_CE_2.15.1_Modified_x64.zip` | PCL CE 2.15.1 修改版二次分发包（约 81 MB） |

## 一、PCL2 / PCL CE 自定义主页安装器

### 兼容性

仅支持 PCL2 / PCL CE **低于 2.99.0.0 的版本**；2.99.0.0 起不适配。检测到 2.99.0.0 或更高的版本时，安装器会弹窗提示：

> 你这个版本的PCL安装主页已经没有意义了  
> 未对您的计算机进行更改

此时不会写入任何文件、配置或开机自启项，本次安装尝试会直接撤销。已安装旧主页的用户仍可手动卸载，卸载后启动器会恢复自带主页。

### 功能

- 图形界面 EXE，启动时不显示控制台窗口；开机自启、主页按钮、日志刷新和彩蛋也都不显示。
- 无窗口启动由 `PCLHomeLaunch.vbs` 完成（由 `wscript.exe` 启动），安装后请勿删除。
- 命令行参数仍可用于安装和卸载；只有这种命令行模式会显示输出窗口。
- 可选择 PCL2 或 PCL CE，只修改所选启动器的配置，不影响另一个启动器。
- 选择数据文件夹或点击“检测”时只检查路径；点击“安装”后才自动识别并自动选中 PCL2 / PCL CE（两种都支持），不会提前跳转。
- 安装或卸载时若所选启动器仍在运行，会显示“要不要帮你关闭”（不附加括号说明）：YES 只关闭当前选择的启动器，NO 取消且不修改任何内容。
- 15 种语言：简体中文、English、繁體中文、日本語、한국어、Français、Deutsch、Español、Português (Brasil)、Русский、Italiano、Nederlands、Polski、Türkçe、Tiếng Việt。
- 卸载后启动器恢复自带主页，其他界面设置保持不变。
- 兼容包含空格、`&`、括号等字符的路径。
- 不注入 DLL；旧版 `InjectDll.ps1` 已移除，不参与构建。
- 安装后保留主页背景、日志查看器和辅助工具。
- 主页右侧一列三等分为“日志文件夹”“联机”“自定义指令”。
- 主页右侧下方提供“自定义指令”管理器：可新增、编辑、删除、保存并执行 Minecraft 指令。第一次执行时请在 15 秒内点击一次游戏窗口，管理器会静默等待、识别并记住它；之后连续点击两次“执行”确认才会发送。每次点击“选择窗口”都会先清除旧目标，再重新识别你随后点击的窗口并更新目标，不会固定为第一次识别结果。管理器会先确认当前在游戏内，并检查是否有 GUI：有 GUI 会自动关闭并多次确认，确认失败则不执行。识别成功时目标窗口行会短暂显示“识别成功”，3 秒后消失。重新打开管理器后需要重新识别，不保存识别缓存。
- 自定义指令保存在 `PCL\CustomCommands.json`；卸载主页时保留该文件，不绕过服务器权限。
- 主页右侧中间提供“联机”入口，打开陶瓦联机（Terracotta）独立窗口：自动在 `PCL\Online`、HMCL 依赖目录和常见安装位置查找陶瓦联机，未安装时可从官方 GitHub Release 下载（约 8 MB，Gitee 镜像备用）并解压到 `PCL\Online` 后启动。窗口直接内嵌 Terracotta 的控制页面（WebView2），图标使用陶瓦联机本身的图标，可用“关闭联机”优雅停止并清理进程，也可“打开所在文件夹”。陶瓦联机由 burningtnt 开发、AGPL-3.0 许可，本项目只调用官方原版程序，不修改也不捆绑；它用房间码联机，进游戏后在“多人游戏”双击“陶瓦联机大厅”加入，房主需先“对局域网开放”。
- 主页“打开游戏目录”按钮名称不变；悬停提示和实际打开位置已改为当前实例文件夹（无选中实例时回退到游戏目录）。
- 主页中部日志区分成等宽两栏：左边显示当前运行中的游戏日志（latest.log），右边显示上一次游戏启动的日志（游戏 logs 目录里最新的 YYYY-MM-DD-N.log.gz；点“记事本”时先解压到临时文件）。下方“启动器日志”面板保持不变。
- 左侧游戏日志像终端尾巴一样自动更新，无需“刷新日志”按钮：PCL CE 2.15 及以上（以及其他支持 CustomLive 局部更新的启动器）每 0.5 秒更新最后 23 行，23 行均分日志卡片，不重载页面、不打断滚动；不支持时自动回退到日志快照。
- “上一次启动”和“启动器日志”改为逐行段落：自动换行的续行悬挂缩进 2 个字符，新日志行仍然顶格；快照只保留最近的行（游戏 200 行、上一次启动 150 行、启动器 150 行），完整日志可直接打开。
- 后台守护脚本每 1 秒重建日志快照；启用局部更新时改为每 10 秒重建，把时间留给 0.5 秒的实时行槽更新。启动器切到最前（成为前台窗口）时再补刷新一次。切到下载、设置等页面时不打扰，回到启动页后自动补刷新。

### 使用

1. 构建或获取 `dist/PCL主页安装[支持CE].zip`。
2. 解压后运行 `PCL主页安装[支持CE].exe`。
3. 选择安装器语言和数据文件夹，然后点击安装；安装器会自动识别并选中对应的 PCL2 / PCL CE。
4. 启动 PCL2 / PCL CE 查看自定义主页。

安装器只写入所选启动器的配置和 PCL 自定义主页目录。卸载时会先要求关闭对应的启动器。

## 二、PCL CE 2.15.1 修改版二次分发包

修改版基于 PCL Community Edition（PCL CE）2.15.1 源码修改并重新构建，是可直接运行的二次分发包，**不是安装器**，不会安装或修改已有的 PCL2 / PCL CE。

### 包内文件

- `PCL2_CE_Release_x64_Modified.exe`：修改版主程序，Windows x64 自包含单文件，解压后直接运行，无需安装，无需另行安装 .NET 运行时。
- `使用说明.txt`：修改内容、使用方法、更新注意事项和重新编译方法。
- `LICENCE.txt`、`LICENSE-Apache-2.0.txt`：原始许可文件。
- `source/PCL-CE-2.15.1-modified-src.zip`：修改后的完整源代码（不含 `bin`、`obj`）。

### 修改内容

- **内置更多功能主页**：在“设置 → 个性化 → 基础”中新增“更多功能主页”开关（配置项 `UiHomepageMoreFeatures`，默认关闭）。开启后在启动页显示内置的更多功能主页，包含文件夹快捷入口、游戏日志、联机与自定义指令；开启后优先于“主页”设置中选择的主页来源。
- **以管理员身份启动游戏**：在启动页右键“启动游戏”会先弹出确认框，确认后通过 UAC 以管理员身份启动游戏；取消 UAC 授权不会启动。游戏运行期间启动器临时切换为红色主题，游戏退出后自动恢复原主题。
- **改进“关闭 Minecraft”**：只有一个运行中的实例时直接关闭；同时有多个实例时弹出多选窗口，按启动时间从旧到新排序，每项显示启动时间与实例名，确认后只关闭勾选的实例，其余保持运行；仍在启动中的实例会先中止启动流程再关闭。
- **Microsoft 登录支持**：保留 Microsoft 登录支持，构建时已内置登录客户端 ID。
- **多语言**：新增界面文案同步到启动器内置的 7 种语言：简体中文、繁體中文、英语（美国）、英语（英国）、日本語、Français、Español。
- **稳定性调整**：游戏进程退出状态与退出码查询增加容错；仅当进程重定向了输出时才注册输出读取事件；模组批量启用、禁用、删除期间跳过窗口切回时的列表刷新。

### 使用

1. 将 `PCL2_CE_2.15.1_Modified_x64.zip` 完整解压到任意目录（不要直接在压缩包内运行）。
2. 双击 `PCL2_CE_Release_x64_Modified.exe` 启动。
3. 如需启用更多功能主页，在“设置 → 个性化 → 基础”中勾选“更多功能主页”，然后返回启动页。

### 注意事项

- 修改版保留 PCL CE 的更新检查。如果官方发布更高版本，在启动器内执行更新会下载并切换为官方版本，修改版功能将不再生效；如需继续使用修改版，请自行保留本压缩包。
- 更多功能主页的快捷入口、游戏日志、联机等功能会在程序目录的 `PCL` 文件夹下生成或调用相关脚本，运行中请勿删除相关文件。
- 本修改版与 PCL 官方、PCL CE 官方及 Microsoft 均无隶属或背书关系。
- 请勿将本包用于收费、倒卖等违反原许可的用途。

### 重新编译

使用 .NET 10 SDK 编译“Plain Craft Launcher 2\Plain Craft Launcher 2.csproj”（Release / x64）。编译前设置环境变量：

- `PCL_WRITE_SECRET=1`
- `PCL_MS_CLIENT_ID` 为 Microsoft 登录用的应用客户端 ID（否则 Release 构建不会内置该客户端 ID，Microsoft 登录将不可用）

### 署名与许可

- Plain Craft Launcher (PCL) 原作者：龙腾猫跃（成都瓜皮龙科技有限公司）。
- PCL Community Edition（PCL CE）：[PCL-Community/PCL-CE](https://github.com/PCL-Community/PCL-CE)。
- `Plain Craft Launcher 2` 目录遵循《PCL 分发有限许可》（见包内 `LICENCE.txt`）；其他目录遵循 Apache License 2.0（见包内 `LICENSE-Apache-2.0.txt`）。
- 本包为第三方基于 PCL CE 的修改版本，修改后的完整源码已随包附带。

## 构建

安装器构建环境：Windows 10/11、PowerShell 5.1、.NET Framework 4.x（系统自带 `csc.exe`）。

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\build.ps1
```

输出位于 `dist/`：

- `PCL主页安装[支持CE].bat`：构建中间产物
- `PCL主页安装[支持CE].exe`：图形界面安装器
- `PCL主页安装[支持CE]-使用说明.txt`
- `PCL主页安装[支持CE].zip`：一键安装包，只包含 EXE 和使用说明

修改版二次分发包位于 `redist/PCL2_CE_2.15.1_Modified_x64.zip`，由上述 PCL CE 修改版源码和构建产物打包而成；发布时作为 Release 资产上传，不进入 GitHub 源码快照。

## 目录结构

```text
build.ps1               生成 BAT、把 BAT 嵌入 EXE，并打包一键安装 ZIP
src/installer.ps1       安装/卸载逻辑、15 种界面语言和主页语言
src/page.xaml           自定义主页模板，含 @@PCLHOME_*@@ 本地化标记
src/launcher.cs         WinForms EXE 引导器，负责解压并运行内嵌 BAT
src/header.bat          BAT 解压和控制台处理
src/tools/              主页按钮使用的辅助脚本、无窗口启动器和共享背景图
src/tools/PCLHomeLaunch.vbs  无窗口启动器：开机自启、按钮、日志刷新和彩蛋
src/tools/CommandManager.ps1 自定义指令管理器，数据保存在 PCL\CustomCommands.json
src/tools/Online.ps1    联机窗口：查找、下载并启动陶瓦联机（Terracotta）
src/tools/AddExclusions.ps1  可选的管理员排除项助手（Defender / Windows Search）
src/tools/ApplyExclusions.cmd 排除项助手的提权入口，不参与主页安装包
redist/                 本地生成的二次分发包（作为 Release 资产上传，不进入源码快照）
redist/PCL2_CE_2.15.1_Modified_x64.zip  PCL CE 2.15.1 修改版二次分发包
publish.ps1             维护脚本：通过 GitHub CLI 发布当前源码快照
```

## 说明

- `Custom.xaml` 是 XAML 片段，不是完整 XML 文档。
- 安装时只把页面写入 `Custom.xaml`（约 30KB），完整的工具、WebView2 库和背景备份写入 `CustomBackup.dat`；自愈逻辑优先读备份，旧安装回退到 `Custom.xaml` 末尾的注释。
- `LogView.xaml` 每份日志只保留最近的行（游戏 200、上一次启动 150、启动器 150），完整日志由按钮直接打开，避免主页实例化上千个段落。
- 后台守护会轮转 `CustomTools.log`、清理未使用的联机 WebView2 缓存，并在 PCL 图片缓存超过 500MB 时按时间裁剪。
- 主页可见文本通过 `@@PCLHOME_*@@` 标记本地化，安装时由 `installer.ps1` 替换；辅助脚本内部和页面注释保持中文。
- `src/tools/InjectDll.ps1` 是旧版 DLL 注入脚本，已从当前版本移除，不参与构建。
- 安装器只修改所选启动器（PCL2 或 PCL CE）的配置。
- 一键安装 ZIP 只包含 EXE 和使用说明，BAT 是构建中间产物。
- 旧版安装后重新安装一次，即可把开机自启项从 PowerShell 命令更新为无窗口 VBS。
- 安装器与修改版二次分发包相互独立：安装器不会安装修改版启动器；修改版压缩包可单独解压运行，也不会改动已安装的 PCL2 / PCL CE 配置。

## 许可证

- 本项目源码：GPL-3.0，详见 [LICENSE](LICENSE)。
- PCL CE 2.15.1 修改版分发包：`Plain Craft Launcher 2` 目录遵循《PCL 分发有限许可》，其他目录遵循 Apache License 2.0；许可证文件随包附带，详见包内 `LICENCE.txt` 与 `LICENSE-Apache-2.0.txt`。
