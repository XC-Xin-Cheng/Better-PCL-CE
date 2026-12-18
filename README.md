# PCL CE 2.15.1 修改版二次分发

基于 PCL Community Edition（PCL CE）2.15.1 源码修改并重新构建的第三方 Windows x64 自包含启动器。本项目为纯二次分发项目，只提供修改后的启动器分发包，不提供安装器。

> 本修改版不是 PCL 或 PCL CE 官方发布的版本，与 PCL 官方、PCL CE 官方及 Microsoft 均无隶属或背书关系。

## 下载

最新版本见 [GitHub Releases](https://github.com/XC-Xin-Cheng/Better-PCL-CE/releases/latest)。

| 文件 | 说明 |
| --- | --- |
| `PCL2_CE_2.15.1_Modified_x64.zip` | PCL CE 2.15.1 修改版二次分发包（约 81 MB） |

## 包内文件

- `PCL2_CE_Release_x64_Modified.exe`：修改版主程序，Windows x64 自包含单文件，解压后直接运行，无需安装，无需另行安装 .NET 运行时。
- `使用说明.txt`：修改内容、使用方法、更新注意事项和重新编译方法。
- `LICENCE.txt`、`LICENSE-Apache-2.0.txt`：原始许可文件。
- `source/PCL-CE-2.15.1-modified-src.zip`：修改后的完整源代码（不含 `bin`、`obj`）。

## 修改内容

- **内置更多功能主页**：在“设置 → 个性化 → 基础”中新增“更多功能主页”开关（配置项 `UiHomepageMoreFeatures`，默认关闭）。开启后在启动页显示内置的更多功能主页，包含文件夹快捷入口、游戏日志、联机与自定义指令；开启后优先于“主页”设置中选择的主页来源。
- **修复联机（陶瓦联机）弹出系统浏览器**：启动陶瓦联机改用 `--hmcl2` 端口文件模式，不再通过系统默认浏览器打开页面；联机页面固定在启动器的 WebView2 中显示，并拦截页面内的新建窗口请求。覆盖升级时会自动替换旧版释放的 `Online.ps1`，并按内容更新 `PCLHomeLaunch.vbs`、`CustomBackup.dat` 等内置辅助文件。
- **以管理员身份启动游戏**：在启动页右键“启动游戏”会先弹出确认框，确认后通过 UAC 以管理员身份启动游戏；取消 UAC 授权不会启动。游戏运行期间启动器临时切换为红色主题，游戏退出后自动恢复原主题。
- **改进“关闭 Minecraft”**：只有一个运行中的实例时直接关闭；同时有多个实例时弹出多选窗口，按启动时间从旧到新排序，每项显示启动时间与实例名，确认后只关闭勾选的实例，其余保持运行；仍在启动中的实例会先中止启动流程再关闭。
- **Microsoft 登录支持**：保留 Microsoft 登录支持，构建时已内置登录客户端 ID。
- **多语言**：新增界面文案同步到启动器内置的 7 种语言：简体中文、繁體中文、英语（美国）、英语（英国）、日本語、Français、Español。
- **稳定性调整**：游戏进程退出状态与退出码查询增加容错；仅当进程重定向了输出时才注册输出读取事件；模组批量启用、禁用、删除期间跳过窗口切回时的列表刷新。

## 使用

1. 将 `PCL2_CE_2.15.1_Modified_x64.zip` 完整解压到任意目录（不要直接在压缩包内运行）。
2. 双击 `PCL2_CE_Release_x64_Modified.exe` 启动。
3. 如需启用更多功能主页，在“设置 → 个性化 → 基础”中勾选“更多功能主页”，然后返回启动页。

## 注意事项

- 修改版保留 PCL CE 的更新检查。如果官方发布更高版本，在启动器内执行更新会下载并切换为官方版本，修改版功能将不再生效；如需继续使用修改版，请自行保留本压缩包。
- 更多功能主页的快捷入口、游戏日志、联机等功能会在程序目录的 `PCL` 文件夹下生成或调用相关脚本，运行中请勿删除相关文件。
- 本修改版与 PCL 官方、PCL CE 官方及 Microsoft 均无隶属或背书关系。
- 请勿将本包用于收费、倒卖等违反原许可的用途。

## 重新编译

使用 .NET 10 SDK 编译 `Plain Craft Launcher 2\Plain Craft Launcher 2.csproj`（Release / x64）。编译前设置环境变量：

- `PCL_WRITE_SECRET=1`
- `PCL_MS_CLIENT_ID` 为 Microsoft 登录用的应用客户端 ID（否则 Release 构建不会内置该客户端 ID，Microsoft 登录将不可用）

修改后的完整源码位于分发包内的 `source/PCL-CE-2.15.1-modified-src.zip`。

## 署名与许可

- Plain Craft Launcher (PCL) 原作者：龙腾猫跃（成都瓜皮龙科技有限公司）。
- PCL Community Edition（PCL CE）：[PCL-Community/PCL-CE](https://github.com/PCL-Community/PCL-CE)。
- `Plain Craft Launcher 2` 目录遵循《PCL 分发有限许可》（见 `LICENCE.txt`）；其他目录遵循 Apache License 2.0（见 `LICENSE-Apache-2.0.txt`）。
- 本包为第三方基于 PCL CE 的修改版本，修改后的完整源码已随包附带。
