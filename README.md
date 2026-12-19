# DriftLC

简体中文 | [English](README.en.md)

DriftLC 是从 Shigz007 的 [ReturnToLC Edge](https://github.com/Shigz007/ReturnToLC-Edge) 衍生的 LiveContainer 侧键插件，沿用 [AGPL-3.0](LICENSE)。上游没有正式 Release，起点为 v0.5.0 预发布版及其后的文档更新（7248f83）。本版 **v1.0.0-beta.1 尚未真机验证**。

想在看视频时让侧键淡下去，又不希望独立悬浮窗口影响 cilicili 的横屏状态栏，因此保留了上游的宿主窗口、页面切换后置顶和点击恢复机制。没有新增窗口、方向或状态栏 Hook，也不更改宿主 SDK 配置。设计参考了 [LCFloatingMenu](https://github.com/dompling/LC-SS-widget-export/tree/main/LCFloatingMenu) 和 [ScreenshotPreventing-iOS](https://github.com/yoxisem544/ScreenshotPreventing-iOS)。

## 安装

1. 在 [预发布页面](https://github.com/Decmoe47/ReturnToLC-Edge/releases/tag/v1.0.0-beta.1) 下载 **DriftLC.dylib** 到「文件」。可用 SHA256SUMS.txt 校验。先移出旧版和原版，避免两份侧键同时响应。
2. 确认目标 App 已启用 TweakLoader。在 LiveContainer 的 Tweaks 中点「＋」→ New Folder，进入新文件夹，点「＋」→ Import Tweak 导入动态库。
3. 目标 App 的 Tweak Folder 选择该文件夹，完全退出后重开。建议先只给一个 App 加载。停用时清空该选择并重开。

## 操作

默认在右侧约六成高度。单击返回 LiveContainer（等待约 0.32 秒排除双击），长按 0.35 秒后拖动，松手吸附或甩向另一侧。双击打开设置，同时预览两种状态。恢复默认需再次确认，会重置当前 App 的位置和外观。

| 设置 | 范围 | 默认 |
| --- | --- | --- |
| 尺寸 | 65%–165% | 100%（9 × 58 pt） |
| 活跃透明度 | 10%–100% | 100% |
| 静止透明度 | 0%–100% | 32% |
| 等待时间 | 0.5–30 秒 | 3 秒 |

触摸宿主窗口会唤醒侧键，最后一指松开后重新计时。拖动、设置和后台期间暂停。淡出取代了上游闲置时向外滑动的动作。即使完全透明，原停靠位置仍有至少 32 × 76 pt 的触摸区，会响应侧键手势。旁白、切换控制、降低透明度或增强对比度可能阻止淡出。配置使用独立前缀和访客 ID，取不到 ID 时使用主包标识，若环境共用同一标识和偏好域，隔离可能失效。

## 截屏时隐藏悬浮按钮（实验性）

默认开启，可双击后即时关闭。此功能使用非官方的 iOS 安全渲染机制，属于实验性功能，可能因系统版本、宿主 App 或 LiveContainer 环境不同而失效，也可能影响 Liquid Glass 显示效果。遇到异常时请关闭此功能。

仅把胶囊放入禁止编辑的安全文本框画布，设置面板和预览仍会出现在截图里。未找到合适画布时回退并提示。画布存在也无法证明系统采集时会排除它。系统截屏是单帧，录屏持续采集，两者均依赖系统处理安全内容，没有单独检测录屏。请勿依赖此功能保护隐私。

若遇到黑块、玻璃异常、宿主画面缺失或截图仍有侧键，双击原停靠位置关闭开关，再对比同一画面。无法操作时从 Tweak Folder 移出插件并重启目标 App。反馈请附系统、容器、App 版本及复现步骤。

## 构建与验证

macOS 安装含 iOS 26+ SDK 的 Xcode 后运行 `bash build.sh`。生成签名的 arm64 动态库（最低部署目标 iOS 15），并运行 C 测试、架构及签名检查。Actions 另构建禁用上游 UIWindow 点击恢复 Hook 的对照版（RTLC_WINDOW_FALLBACK=0），仅用于排查。

**以下全部待真机验证**，请在 iOS 26、27 的 LiveContainer 中分别测试。

- 单击返回、双击不返回、长按拖动、换边、旋转 180°、重开恢复，确认两个 App 设置互不影响，重置仅影响当前 App。
- 调整四个滑块，对比预览与实际侧键。静止设为 0%，测试盲点按、拖动、宿主滚动与多指触摸、后台恢复、切换窗口。
- 页面跳转、Tab、模态、遮挡后点击。cilicili 横屏全屏和退出时检查时间是否与标题重叠、状态栏是否恢复。
- 关闭面板，分别开关保护，在明暗背景截屏并录屏，逐帧核对侧键、背景、玻璃、键盘及触摸。调试时令画布匹配失败检查回退。
