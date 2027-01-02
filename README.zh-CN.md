<div align="center">

<img src="./assets/banner.svg" alt="PlayShip 桌面工作台" width="100%" />

<p>
  <a href="./README.md">English</a> · <strong>简体中文</strong>
</p>

<p>
  <a href="https://playship.kardlab.site">官网</a> ·
  <a href="#下载安装">下载安装</a> ·
  <a href="#界面预览">界面预览</a> ·
  <a href="#核心能力">核心能力</a> ·
  <a href="#隐私与安全">隐私与安全</a> ·
  <a href="#配套开源-cli">开源 CLI</a>
</p>

<p>
  告别卡顿繁琐的 Google Play Console 网页后台。在一个原生 macOS / Windows 桌面工作台里，完成 16 KB 上架体检、多轨道灰度发版、多语种商店素材对比同步与 170 国家/地区 PPP 定价。
</p>

</div>

> **公开测试版（`v0.8.7-beta`）**：公测期间全部 Pro 功能免费开放。想在 v1.0 正式发布前锁定 **$29 终身买断早鸟价**（无需预付）？[登记早鸟名额](https://tally.so/r/5Xz5EZ)。如果你在寻找 100% 离线的开源上架体检 CLI 与 GitHub Action，请前往 `playship-app/playship-doctor`。

## 下载安装

### 通过 Homebrew 安装（macOS 推荐）

```bash
brew install --cask playship-app/tap/playship
xattr -cr /Applications/PlayShip.app
```

### 手动下载安装包

也可以直接从右侧 **Releases** 页面下载对应架构的 `.dmg`：

| 平台 | 架构 | 安装包格式 | 当前状态 |
| :--- | :---: | :---: | :---: |
| **macOS** | Apple Silicon (`arm64`) | `.dmg` | 已发布（[`v0.8.7-beta`](https://github.com/playship-app/playship/releases/tag/v0.8.7-beta)） |
| **macOS** | Intel (`x64`) | `.dmg` | 已发布（[`v0.8.7-beta`](https://github.com/playship-app/playship/releases/tag/v0.8.7-beta)） |
| **Windows** | `x64` | `.msi` / `.exe` | 即将推出 |

### macOS 公测版首次打开说明

公测验证阶段的安装包暂未做 Apple 商业公证。安装后若首次双击提示“无法验证开发者”或“文件已损坏”，在终端执行一次以下命令即可正常打开：

```bash
xattr -cr /Applications/PlayShip.app
```

每个 Release 均附带 `SHA256SUMS.txt` 供校验安装包完整性。

## 界面预览

> *维护者提示：在项目目录下运行 `./scripts/capture_screenshots.sh` 即可一键生成下方 4 张高清界面截图。*

| 应用概览与轨道状态 | 发版前体检与权限基线 |
| :---: | :---: |
| <img src="./assets/screenshots/overview.png" alt="PlayShip 应用概览" width="420" /> | <img src="./assets/screenshots/preflight.png" alt="PlayShip 发版体检" width="420" /> |

| 170 国家/地区 PPP 定价工作台 | 多语种商店素材与差异同步 |
| :---: | :---: |
| <img src="./assets/screenshots/pricing.png" alt="PlayShip PPP 定价" width="420" /> | <img src="./assets/screenshots/store-assets.png" alt="PlayShip 商店素材" width="420" /> |

## 核心能力

- **发版前深度体检与权限基线**：纯 Rust 离线解析 `.aab`，秒检 16 KB ELF64 页对齐、Upload Key 指纹、可调试标志、Target SDK 与 16 项高危受限权限，支持项目级权限声明白名单管理。
- **多轨道灰度发布与独立通知中心**：一站式上传 `.aab`、ProGuard mapping 与 Native 调试符号，支持 `5% → 20% → 50% → 100%` 灰度推进、统一轨道晋升、暂停/恢复轨道与完整发布历史追溯，并在独立通知中心集中查看按应用隔离的告警与发版动态。
- **174 国家/地区 PPP 定价与促销工作台**：内置离线购买力平价（PPP）试算沙盒与批量调价工作台，支持订阅与一次性商品折扣、免费试用、定时起止时间调度、实时折后价预览与调价前快照回滚。
- **多语种商店文案与截图差异同步**：集中管理多语种标题、简介、更新日志与多设备截图，按项目隔离本地元数据并在发版确认时支持手动勾选同步，推送 Play Console 前先看清晰 Diff。
- **自带 API Key（BYOK）AI 翻译与文案（永久免费）**：支持接入你自己的 OpenAI / Gemini / Claude / 本地 Ollama 密钥做多语言翻译与更新日志润色，零加价、零付费墙。
- **内置本地 MCP Server**：可与 Claude Desktop、Cursor 等 AI 工具直连，用自然语言协同完成发版前检查与状态查询。

## 隐私与安全

- **100% 本地直连，无中转云端**：所有 Google Play API 请求均由你的本机直接发出，Service Account JSON 密钥绝不离开你的电脑。
- **系统级钥匙串存储**：敏感凭据加密存入 macOS Keychain / Windows 凭据管理器，不落明文配置文件。
- **写操作显式确认与状态锁**：所有线上写入操作（发版、调价、商店同步）均需 Diff 预览确认并受执行锁保护。

## 配套开源 CLI

想在 GitHub Actions 或本地 Gradle 打包脚本里做 100% 离线、零凭据的上架前门禁检查？

欢迎使用我们的开源项目 **`playship-doctor`**（`MIT OR Apache-2.0` 协议，位于 `playship-app/playship-doctor`），与 PlayShip 桌面端共享同一套项目配置字段。

## 问题反馈与路线图

使用中遇到任何问题、打包异常或想要的新功能，欢迎直接在本仓库提交 **Issue** 或在 **Discussions** 留言——公测期用户的真实反馈将直接决定 `v1.0` 的优先级。
