# 项目维护说明

- 本项目是 PCL CE 2.15.1 修改版的纯二次分发项目，不再包含 PCL 自定义主页安装器。
- 分发资产为 `redist/PCL2_CE_2.15.1_Modified_x64.zip`，包内包含修改版主程序、使用说明、原始许可文件和修改后的完整源码。
- 本地维护用源码归档位于 `source/PCL-CE-2.15.1-modified-src.zip`，不进入 GitHub 源码快照。
- 修改文档或发布脚本后，执行发布脚本更新 GitHub `main` 分支：
  ```powershell
  powershell -NoProfile -ExecutionPolicy Bypass -File .\publish.ps1 -Message "本次改动摘要"
  ```
- `publish.ps1` 使用已登录的 GitHub CLI（XC-Xin-Cheng），通过 GitHub Git Data API 将仓库同步为当前纯分发文件快照（README、AGENTS、.gitignore、使用说明、许可和发布脚本）。
- 每次完成提交后，创建或更新 GitHub Release 并设为 Latest；Release 只上传纯分发资产（如 `PCL2_CE_2.15.1_Modified_x64.zip`），不要上传安装器资产。资产名使用 ASCII，不要覆盖旧版本标签。
- 不要修改 `D:\PCL` 或 `D:\PCL-CE`；测试请使用沙箱目录（如 `C:\Users\qhad\AppData\Local\PCLTestSandbox`）。
- 修改版基于 PCL CE 2.15.1，保留 Microsoft 登录支持（构建时设置 `PCL_WRITE_SECRET=1` 和 `PCL_MS_CLIENT_ID`）；更新说明需注意官方内更新会覆盖修改版。
