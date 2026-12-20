# Inbox 和 All Agents 对照记录

本次依据 Grok Build 1.24.1（39475）解密包的 Swift 类型、颜色资源、图标字体和两张原生截图校准。未将整张截图作为 SwiftUI 背景，也未将截图或账号内容提交给 GitHub。原包元数据没有保存每一个运行时参数。下表区分可直接验证的来源。

| 位置 | 原包证据 | 截图中的可见状态 |
|---|---|---|
| 首页 | InboxView 0x49fb258，ViewTitle、InboxStatusTileGrid、InboxProjectsSection、WorkspaceFolderCell、InboxRemoteControlRows、FloatingComposerModifier | 四个状态入口，下面依次为项目、工作区和远程控制 |
| 卡片 | InboxTile 0x49fb130，BgElevated、BorderTertiary、TextPrimary、TextQuaternary。InboxStatusTileGrid 0x49fb0dc 关联 IconBrand、IconYellow、IconMagenta | All Agents 无计数，其余三个显示计数。图标与文字在左下方 |
| 顶部操作 | InboxView 的 0xf44860 和 0xf44a34 对应 folderPlus 和 search，AgentsView 的 0xf050fc 和 0xf052a4 对应 listFilter 和 search。图标大小均为 toolbar 22 pt | 分离的圆形玻璃按钮，列表页有返回按钮 |
| 列表 | AgentsView 0x49faee8，AgentSection 0x49f1b2c，AgentCell 0x49f11d4 | Open PR、Read 可折叠分组。标题、状态、副标题与缩进分隔线 |
| 输入 | FloatingComposerModifier 0x49f8088，Plan, ask, build... 字符串地址 0x4d0bf70 | 收起的单行胶囊。首页有波形按钮，All Agents 无此按钮 |

## 屏幕测量

参考图为 1206 × 2622 像素。按 3 倍屏幕比例折合 402 × 874 pt。顶部操作的圆形区域为 44 pt，标题左边距为 20 pt。两排卡片顶边为 183 pt 与 303 pt，高度 108 pt，左右边距 16 pt，列间距 12 pt。输入胶囊左右各 12 pt，顶边约 784 pt，底边约 840 pt。列表文字左边距 52 pt。数值来自图像测量，不能证明所有机型均采用相同的固定布局。

头像、项目、会话与电脑名称取决于账号。模拟器使用匿名标题，普通安装默认不带会话。无账号时显示通用头像和未连接提示。截图中没有展开态、语音通话或配对完成后的内容，不能据此推断这些状态的完整样式。
