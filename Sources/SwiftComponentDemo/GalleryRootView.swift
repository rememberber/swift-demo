import SwiftUI

@main
struct SwiftComponentDemoApp: App {
    var body: some Scene {
        WindowGroup {
            GalleryRootView()
                .frame(minWidth: 1280, minHeight: 800)
        }
        .commands {
            SidebarCommands()
            CommandGroup(replacing: .help) {
                Button("打开总览") {
                    NotificationCenter.default.post(name: .galleryGoHome, object: nil)
                }
                .keyboardShortcut("0", modifiers: [.command])
            }
        }
    }
}

extension Notification.Name {
    static let galleryGoHome = Notification.Name("galleryGoHome")
}

struct GalleryRootView: View {
    @State private var selection: GallerySection? = .overview
    @State private var query = ""

    private var sections: [GallerySection] {
        guard !query.isEmpty else { return GallerySection.allCases }
        return GallerySection.allCases.filter {
            $0.rawValue.localizedCaseInsensitiveContains(query)
                || $0.subtitle.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        NavigationSplitView {
            List(sections, selection: $selection) { section in
                Label(section.rawValue, systemImage: section.symbol)
                    .tag(section)
            }
            .navigationTitle("SwiftUI 组件演示")
            .searchable(text: $query, prompt: "搜索组件")
            .toolbar {
                ToolbarItem {
                    Button {
                        selection = .overview
                    } label: {
                        Label("首页", systemImage: "house")
                    }
                    .help("返回总览")
                }
            }
        } detail: {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    HeaderView(section: selection ?? .overview)
                    selectedContent
                }
                .padding(28)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(.background)
        }
        .onReceive(NotificationCenter.default.publisher(for: .galleryGoHome)) { _ in
            selection = .overview
        }
    }

    @ViewBuilder
    private var selectedContent: some View {
        switch selection ?? .overview {
        case .overview:
            OverviewShowcase { selection = $0 }
        case .textMedia:
            TextMediaShowcase()
        case .controls:
            ControlsShowcase()
        case .inputs:
            InputsFormsShowcase()
        case .collections:
            CollectionsShowcase()
        case .layout:
            LayoutShowcase()
        case .navigation:
            NavigationShowcase()
        case .data:
            ProgressDataShowcase()
        case .drawing:
            CanvasMotionShowcase()
        case .presentation:
            PresentationShowcase()
        case .modifiers:
            ModifiersShowcase()
        case .materials:
            MaterialsShowcase()
        case .gestures:
            GesturesShowcase()
        case .state:
            StateManagementShowcase()
        case .accessibility:
            AccessibilityShowcase()
        case .containers:
            ContainersShowcase()
        }
    }
}

struct OverviewShowcase: View {
    let onSelect: (GallerySection) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            DemoCard(title: "快速开始", subtitle: "运行 swift run 或 Xcode 打开 Package") {
                VStack(alignment: .leading, spacing: 8) {
                    CodeSnippet(text: "cd cursor_dev && swift run")
                    Text("共 \(GallerySection.allCases.count - 1) 个组件分类，覆盖 SwiftUI 常用 API。")
                        .foregroundStyle(.secondary)
                }
            }

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 240), spacing: 16)], spacing: 16) {
                ForEach(GallerySection.allCases.filter { $0 != .overview }) { section in
                    Button {
                        onSelect(section)
                    } label: {
                        DemoCard(title: section.rawValue, subtitle: section.subtitle) {
                            HStack {
                                Image(systemName: section.symbol)
                                    .font(.title2)
                                    .foregroundStyle(.blue)
                                    .frame(width: 36)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundStyle(.tertiary)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
