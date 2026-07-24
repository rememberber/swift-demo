import SwiftUI

enum GallerySection: String, CaseIterable, Identifiable {
    case overview = "总览"
    case textMedia = "文本与媒体"
    case controls = "控件"
    case inputs = "输入与表单"
    case collections = "列表与表格"
    case layout = "布局"
    case navigation = "导航"
    case data = "进度与数据"
    case drawing = "画布与动画"
    case presentation = "弹层与对话框"
    case modifiers = "修饰符"
    case materials = "材质与样式"
    case gestures = "手势与交互"
    case state = "状态管理"
    case accessibility = "无障碍"
    case containers = "容器与反馈"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .overview: "sparkles"
        case .textMedia: "textformat.size"
        case .controls: "slider.horizontal.3"
        case .inputs: "keyboard"
        case .collections: "list.bullet.rectangle"
        case .layout: "square.grid.3x3"
        case .navigation: "arrow.triangle.turn.up.right.diamond"
        case .data: "chart.bar.xaxis"
        case .drawing: "paintbrush.pointed"
        case .presentation: "rectangle.on.rectangle"
        case .modifiers: "wand.and.stars"
        case .materials: "paintpalette"
        case .gestures: "hand.tap"
        case .state: "arrow.triangle.2.circlepath"
        case .accessibility: "accessibility"
        case .containers: "shippingbox"
        }
    }

    var subtitle: String {
        switch self {
        case .overview: "浏览全部组件分类"
        case .textMedia: "Text、Label、Image、SF Symbols、AsyncImage"
        case .controls: "Button、Toggle、Picker、Slider、Stepper、Menu"
        case .inputs: "TextField、SecureField、TextEditor、Form、DatePicker"
        case .collections: "List、Table、OutlineGroup、DisclosureGroup"
        case .layout: "Stack、Grid、LazyGrid、ScrollView、ViewThatFits"
        case .navigation: "NavigationSplitView、NavigationStack、TabView"
        case .data: "ProgressView、Gauge、Charts 图表"
        case .drawing: "Canvas、TimelineView、Animation、PhaseAnimator"
        case .presentation: "Sheet、Popover、Inspector、Alert、ConfirmationDialog"
        case .modifiers: "Environment、GeometryReader、Transform、Clip"
        case .materials: "Material、Gradient、Shadow、Border"
        case .gestures: "Tap、Drag、Magnification、LongPress"
        case .state: "@State、@Binding、@Observable、@AppStorage"
        case .accessibility: "Labels、Hints、Values、Sort Priority"
        case .containers: "GroupBox、ContentUnavailableView、SensoryFeedback"
        }
    }
}

struct Person: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let role: String
    let score: Int
    let symbol: String

    static let samples = [
        Person(name: "张明", role: "设计", score: 92, symbol: "paintpalette"),
        Person(name: "李华", role: "iOS", score: 87, symbol: "iphone"),
        Person(name: "王芳", role: "后端", score: 76, symbol: "server.rack"),
        Person(name: "陈杰", role: "测试", score: 81, symbol: "checklist"),
        Person(name: "刘洋", role: "产品", score: 88, symbol: "lightbulb")
    ]
}

struct Topic: Identifiable {
    let id = UUID()
    let title: String
    let symbol: String
    var children: [Topic]? = nil

    static let samples = [
        Topic(title: "导航", symbol: "sidebar.left", children: [
            Topic(title: "NavigationSplitView", symbol: "rectangle.split.3x1"),
            Topic(title: "NavigationStack", symbol: "square.stack.3d.up"),
            Topic(title: "TabView", symbol: "square.grid.2x2")
        ]),
        Topic(title: "控件", symbol: "switch.2", children: [
            Topic(title: "Button", symbol: "button.programmable"),
            Topic(title: "Picker", symbol: "filemenu.and.selection"),
            Topic(title: "Toggle", symbol: "switch.2")
        ]),
        Topic(title: "弹层", symbol: "rectangle.on.rectangle", children: [
            Topic(title: "Sheet", symbol: "rectangle.portrait.bottomhalf.inset.filled"),
            Topic(title: "Popover", symbol: "bubble"),
            Topic(title: "Alert", symbol: "exclamationmark.bubble")
        ])
    ]
}

struct ChartPoint: Identifiable {
    let id = UUID()
    let label: String
    let value: Double
}

extension ChartPoint {
    static let weekly: [ChartPoint] = [
        ChartPoint(label: "周一", value: 32),
        ChartPoint(label: "周二", value: 54),
        ChartPoint(label: "周三", value: 41),
        ChartPoint(label: "周四", value: 78),
        ChartPoint(label: "周五", value: 63),
        ChartPoint(label: "周六", value: 45),
        ChartPoint(label: "周日", value: 82)
    ]
}

@Observable
final class CounterStore {
    var count = 0
    var history: [String] = []

    func increment() {
        count += 1
        history.append("+\(count) @ \(formattedNow())")
    }

    func decrement() {
        count -= 1
        history.append("-\(count) @ \(formattedNow())")
    }

    func reset() {
        count = 0
        history.append("reset @ \(formattedNow())")
    }

    private func formattedNow() -> String {
        Date().formatted(date: .omitted, time: .standard)
    }
}

enum NavigationDestination: Hashable {
    case detail(String)
    case settings
}

private func formattedNow() -> String {
    Date().formatted(date: .omitted, time: .standard)
}
