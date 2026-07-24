# SwiftComponentDemo

macOS 上的 **SwiftUI 全组件演示**，按分类组织、可搜索、可直接运行。

## 组件分类（16 个）

| 分类 | 涵盖内容 |
|------|----------|
| 文本与媒体 | Text、AttributedString、Label、Badge、AsyncImage、SF Symbols |
| 控件 | Button、Toggle、Picker、Slider、Stepper、Menu、ShareLink |
| 输入与表单 | TextField、SecureField、TextEditor、Form、DatePicker、ColorPicker |
| 列表与表格 | List、Table、OutlineGroup、DisclosureGroup、LazyVStack |
| 布局 | Stack、Grid、LazyVGrid、ViewThatFits、Spacer |
| 导航 | NavigationStack、TabView、NavigationLink、Toolbar |
| 进度与数据 | ProgressView、Gauge、Swift Charts 柱状/折线图 |
| 画布与动画 | Canvas、TimelineView、Animation、PhaseAnimator、Shapes |
| 弹层与对话框 | Sheet、Popover、Inspector、Alert、ConfirmationDialog |
| 修饰符 | Transform、Clip、GeometryReader、Environment、Redacted |
| 材质与样式 | Material、Gradient、Shadow、foregroundStyle |
| 手势与交互 | Tap、Drag、Magnification、LongPress |
| 状态管理 | @Observable、@Binding、@AppStorage、onChange、Equatable |
| 无障碍 | accessibilityLabel、Hint、Value、SortPriority |
| 容器与反馈 | GroupBox、ControlGroup、SensoryFeedback、ContentUnavailableView |

## 运行

```bash
cd cursor_dev
swift run
```

或在 Xcode 中打开 `Package.swift`，运行 `SwiftComponentDemo` scheme。

## Worktree

本目录为 `cursor_dev` 分支的 git worktree：

```bash
git worktree list
# .../swift-demo      [dev]
# .../cursor_dev      [cursor_dev]
```

## 要求

- macOS 14+
- Swift 5.9+ / Xcode 15+
