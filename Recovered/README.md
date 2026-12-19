# Grok Build 1.24.1 (39475) SwiftUI 结构预览

在 Mac 上用 Xcode 26 或兼容版本打开 Recovered.xcodeproj，选择 Recovered 和 iOS 26 模拟器运行。也可在本目录执行 `sh check.sh` 做模拟器编译检查。工程的部署版本是生成时的选择，不能据此判断原包使用哪个 Xcode。Windows 侧仅验证语法、工程结构和提取数据。

## 本地附件

将 RECOVER_VIEW 设为 Composer，从输入栏的加号进入 Context。生成器读取 0xb68b20 的构造参数、六个菜单枚举分支及附件类型，按选择器状态绑定 Photos、Videos 和 Files。相机、截图分类和 MCP Servers 仍禁用。加号使用原字体和字号，按钮外观尚未完整恢复。

附件栏沿用提取的水平滚动、附件格和关闭控件结构。系统选择器、缩略图、点击后的 Quick Look 和移除逻辑由本地适配代码提供。原始字段能确认 onTap 与 onClose，不能证明原版也使用 Quick Look。导入的临时副本在对象释放时尝试删除，不上传，导入失败详情见 Xcode 控制台。尚未在 iOS 上验证。

## 切换视图

默认从 InboxView 进入。打开 Recovered/Bodies 下的 Swift 文件，在 Debug 下用 Canvas 预览单个类型。也可以在 Product → Scheme → Edit Scheme → Run → Arguments 的环境变量中修改以下选项，然后重新运行。

- RECOVER_VIEW 可填 Composer、ModelsSheet、ChatRowContent 等，完整名称见 mapping.json。单独预览依赖外部内容的修饰器可能为空。
- RECOVER_DIAGNOSTICS 默认 1。双括号 ⟦…⟧ 标记无法恢复的内容。设为 0 后会隐藏，部分页面会留白。
- RECOVER_CANDIDATES 默认 0。设为 1 会按函数内引用顺序试填候选文字，可能对应其他分支或调试信息。170 处候选映射均未经逐控件验证。
- RECOVER_LABEL_ORDER 默认 0。设为 1 会试填 39 处按构造调用顺序匹配的标题。另有 15 处依据单一调用、重复分支、导航目标或模型分区推断的文字默认启用。
- RECOVER_WORKSPACES 默认 0，预览 Inbox。设为 1 可预览 Workspaces 标题。RECOVER_DRAFT_MODE 默认 0，提示为 Plan, ask, build...，设为 1 显示 Draft a task, message...。这两个变量只选择文案分支。
- RECOVER_ICON_ORDER 默认 0。设为 1 会按调用地址和节点顺序试填 33 处图标，其中包含 ComposerSubmitButton 的系统图标。顺序对应关系尚未确认。
- RECOVER_BRANCHES 例如 `InboxView.75=0,InboxView.76=0` 预览空状态。0 和 1 分别选第一和第二分支。mapping.json 记录各节点默认值。

## 证据和边界

bodies.json 保存主程序 SHA256、类型描述符、Body 编码、候选树和字符串引用。getter 为虚拟地址，typeOffset 与 descriptor 为文件偏移。references 每项依次为指令偏移、字符串偏移和候选值，内联字符串的第二项为 null。mapping.json 按类型列出分支、链接、简化项和候选文案。函数名 n 加节点号可定位到对应 Swift 文件。

12 个模块的 602 条 Body 包括组件和修饰器。反射信息只能约束部分泛型结构，泛型替换、参数位置和分支选择都可能有误。通用生成器使用 AnyView 分隔类型，保留可识别的布局和修饰器。没有取到间距和方向时使用系统默认值，安全区域栏近似放在底部。可选项通常显示，循环预览一项，遇到递归或深度上限会停止。未知容器尽量展示其内容。图标、颜色、字体、UIKit 自定义控件、动作、状态和服务端数据未完整恢复。

## 本地交互

### 应用图标选择

在个人资料页进入 App Icon，或将 RECOVER_VIEW 设为 AppIconPickerRow。选择图标只改变局部状态，Cancel 放弃选择，Done 才请求 iOS 修改当前安装的 Recovered 应用图标。Light 对应主图标，传入 nil。若系统不支持或切换出错，选择将回到当前图标，错误写入控制台。该行为尚未在 iOS 设备验证。独立预览 AppIconPickerSheet 时没有上层弹窗可以关闭。

图标名称、iPhone 和 iPad 声明来自 IPA 的 Info.plist，预览图来自 Assets.car，主图标另有两张 PNG。0x559d3a0 与 0x559d430 两处表均给出 Testflight、Dark、Light 顺序。0x1e7d10 调用系统切换接口，0x1e4d08 与 0x1e50d0 调用 dismiss。布局使用原包的 16 点横向间距、6 点图块内边距和 0.2237 圆角比例。选中框及确认后的关闭时机仍需实机核对。

### 输入与面板

输入栏复用原结构中与编辑器同层的提示文字，利用局部文本绑定控制显隐。提示语取自 0xc098f8 和 0xb4f1bc 的引用。首页标题分别核对了 0xf3e14c 与 0xf3cd18 两处条件选择。bodies.json 中 labels 记录控件构造函数的直接调用，mapping.json 中 labels 对应 54 处绑定，涉及 51 个不同调用点。已用 Capstone 核对调用地址。文字归属、默认分支和交互仍需模拟器验证。

从 InboxView 预览工具栏的个人资料、搜索和添加工作区入口。Composer 的候选入口包括仓库、运行环境、系统、用量、模型和添加上下文。生成器从 9 个回调中的 LDRSW、布尔赋值和 LazyState.wrappedValue.setter 调用恢复字段名，依据闭包名、控件标识、类型和分支顺序推断触发位置。bodies.json 的 presentations 保存指令地址，mapping.json 的 presentations 保存触发节点。运行时改用局部布尔状态，未还原原应用的权限、数据校验、远程操作或完整业务逻辑。工具栏布局为默认值，原本的条件显示仅部分保留。

静态检查会沿生成函数的默认分支核对 10 个目标。尚未在模拟器中验证入口可见性、手势响应和返回路径。9 处 searchable 使用本地输入绑定，提示文字和部分标题取自原版字符串，ModelsSheet 只筛选已识别的 Auto 行，未匹配时按 0xc5d768 和 0xc5d7b8 的原文拼接提示。大小写不敏感匹配是预览选择，未接入在线模型或其他搜索服务。34 处关闭控件依据 CursorToolbarItem.close 调用及控件标识生成，调用 SwiftUI dismiss。关闭工厂位于 0x1ac5ff4，字形索引读取自 0x45298d0。收件箱搜索与添加按钮的图标来自 0xf44a34 和 0xf44860 两个调用点，采用 toolbar 字号。

将 RECOVER_VIEW 设为 AcknowledgementsView，可在独立预览导航栈里查看 IPA 自带的 21 项开源库记录。列表名称取自 name，详情标题、许可证名和正文分别使用 name、license 和 licenseText。绑定规则由结构和数据字段推断，原包的正文支持文本选择。生成器对该列表选择无附加按钮的行分支。尚未恢复详情工具栏的网站链接。单独预览 AcknowledgementDetailView 默认使用第一条记录。

## 布局与样式验证

在 bodies.json 中，layout 包含 SwiftUI 构造函数的调用偏移、入口、函数作用域以及可读取的常量参数。colors 记录 CursorUI 颜色访问器及资源目录中的同名颜色。mapping.json 列出实际采用的节点。single 表示同类型只有一个候选调用和一个节点，root 表示外层容器与 getter 对应，chain 表示按嵌套次序匹配的内边距，scope 表示按局部函数识别。以上均属于静态推断。

本次生成使用了 144 处布局参数、180 处标准样式和 50 处颜色。输入栏横向滚动的调用位于 0xb68b80，根堆栈位于 0xb500fc，拖动条的颜色和尺寸位于 0xb553c0 和 0xb55414。使用 Capstone 和 Mach-O 符号表交叉核对了 194 条调用的目的地址。该检查不能证明原版运行时的视觉效果。未解析的布局仍采用默认值，未恢复的自定义按钮样式、动态尺寸和颜色会影响外观。

## 原包字体和图片

Fonts.plist 注册包内三份字体。Assets.car 按原样复制。bodies.json 的 icons 保存 CursorIcon 的 809 项枚举和两套 Unicode 表，表地址为 0x4525ef8 和 0x4527840，8 档字号来自 0x4529598。映射仅适用于校验通过的 39475 主程序。mapping.json 的 icons 按节点记录调用地址和匹配方式。除工具栏外，默认启用 32 个候选位置，其中 27 个使用 CursorIcons16-Regular，其他使用系统符号或资源目录。unique 表示该类型的候选值唯一，实际分支和动态缩放仍需核对。图标由原始字形渲染，正文字体尚未逐控件映射。没有恢复的图片继续保留占位。

生成器按类型参数生成了 14 个 Menu、4 个具有明确目标类型的 NavigationLink 和 22 个局部绑定。可在 ProfileAccountActionsSection 和 AcknowledgementsView 的生成文件中追踪到 AcknowledgementDetailView。嵌入式导航链接需要外层导航栈。未恢复动作的按钮和目标不明的链接保持禁用。局部状态只在当前视图中保存。

## 输入框和粘贴

在 Composer 中测试输入、粘贴普通文本和多张图片。提取器解析 PasteAwareTextView.makeUIView（0xc73378）中的 Objective-C 调用，生成 12 项 UIKit 设置，每行保留调用地址。输入框使用原版标识 composer.promptTextField、系统正文样式、TextPrimary 颜色与原始内边距。原版字体缩放上限和编辑器高度算法仍未完全还原。

ImagePasteTextView.paste（0xc72678）在 0xc72744 调用图片回调。适配代码在用户粘贴时接收图片，以临时 PNG 加入当前附件栏，普通文字交给 UIKit 处理。PNG 编码为本地适配选择。输入法组词期间阻止外部文本回写。需用 iOS 验证中文输入、图文混合粘贴、缩略图和移除。提及、斜杠菜单、硬件回车发送及服务器通信尚未接入。

将 RECOVER_VIEW 设为 PierreDiffWebView 可单独加载原包差异查看器。默认数据是测试用 Swift 补丁，向模拟器应用容器 Documents 目录放入名为 preview.patch 的单文件 UTF-8 unified diff 后重新启动可替换数据。Tools/PierreHost.swift.in 负责在 WKWebView 和本地文件之间转接。HTML、样式、JavaScript 和 worker 对应原包文件，仅增加 .bin 后缀供构建系统复制。Tools/pierre-hashes.json 记录校验值。原始资源已在 Chrome 测试浅色和深色显示，WKWebView 适配尚待 iOS 验证。

## 重跑

在解压目录的根目录执行以下命令。保留随包工程作为工程配置模板，生成前备份手动改过的输出文件。包中没有 IPA。如只调整 Swift 映射，可将 Recovered/bodies.json 复制为 Tools/bodies.json，跳过第一条命令。

```sh
python3 Tools/recover_body.py "/path/to/Grok Build_1.24.1_decrypted.ipa"
python3 Tools/generate_swift.py
python3 -m pip install tree-sitter tree-sitter-swift pbxproj
python3 Tools/check_recovered.py
sh Recovered/check.sh
```

前两步只需要 Python 3.10+ 标准库。第三步安装静态核验依赖。最后一步需要 Mac 和 Xcode。
