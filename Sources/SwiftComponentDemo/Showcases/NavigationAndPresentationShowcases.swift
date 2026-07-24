import SwiftUI

struct NavigationShowcase: View {
    @State private var path: [NavigationDestination] = []
    @State private var selectedTab = 0

    var body: some View {
        DemoGrid {
            DemoCard(title: "NavigationStack", subtitle: "路径绑定与程序化导航") {
                NavigationStack(path: $path) {
                    VStack(alignment: .leading, spacing: 12) {
                        Button("进入详情页") {
                            path.append(.detail("SwiftUI Demo"))
                        }
                        Button("进入设置") {
                            path.append(.settings)
                        }
                        if !path.isEmpty {
                            Button("清空路径", role: .destructive) {
                                path.removeAll()
                            }
                        }
                        CodeSnippet(text: "NavigationStack(path: $path) { ... }")
                    }
                    .navigationDestination(for: NavigationDestination.self) { dest in
                        switch dest {
                        case .detail(let title):
                            DetailDestinationView(title: title)
                        case .settings:
                            SettingsDestinationView()
                        }
                    }
                }
                .frame(height: 220)
            }

            DemoCard(title: "TabView", subtitle: "分页标签页") {
                TabView(selection: $selectedTab) {
                    Label("首页", systemImage: "house")
                        .tag(0)
                        .tabItem { Label("首页", systemImage: "house") }
                    Label("发现", systemImage: "sparkle.magnifyingglass")
                        .tag(1)
                        .tabItem { Label("发现", systemImage: "sparkle.magnifyingglass") }
                    Label("我的", systemImage: "person.crop.circle")
                        .tag(2)
                        .tabItem { Label("我的", systemImage: "person.crop.circle") }
                }
                .frame(height: 180)
            }

            DemoCard(title: "NavigationLink", subtitle: "声明式跳转") {
                NavigationStack {
                    List {
                        NavigationLink("关于 Demo") {
                            DetailDestinationView(title: "关于")
                        }
                        NavigationLink {
                            SettingsDestinationView()
                        } label: {
                            Label("设置", systemImage: "gearshape")
                        }
                    }
                    .navigationTitle("链接示例")
                }
                .frame(height: 200)
            }

            DemoCard(title: "Toolbar", subtitle: "工具栏按钮与 placement") {
                NavigationStack {
                    Text("当前页面内容")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(.quaternary.opacity(0.3))
                        .navigationTitle("Toolbar 示例")
                        .toolbar {
                            ToolbarItem(placement: .primaryAction) {
                                Button {} label: { Label("新建", systemImage: "plus") }
                            }
                            ToolbarItemGroup(placement: .automatic) {
                                Button {} label: { Image(systemName: "magnifyingglass") }
                                Button {} label: { Image(systemName: "ellipsis.circle") }
                            }
                        }
                }
                .frame(height: 160)
            }
        }
    }
}

private struct DetailDestinationView: View {
    let title: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.title.bold())
            Text("这是 NavigationStack 推送的详情页。")
                .foregroundStyle(.secondary)
        }
        .padding()
        .navigationTitle(title)
    }
}

private struct SettingsDestinationView: View {
    var body: some View {
        Form {
            Toggle("深色模式跟随系统", isOn: .constant(true))
            Toggle("启用动画", isOn: .constant(true))
        }
        .navigationTitle("设置")
    }
}

struct PresentationShowcase: View {
    @State private var showSheet = false
    @State private var showPopover = false
    @State private var showAlert = false
    @State private var showDialog = false
    @State private var showInspector = false

    var body: some View {
        DemoGrid {
            DemoCard(title: "Sheet 与 Popover", subtitle: "次级界面") {
                HStack {
                    Button("Sheet") { showSheet = true }
                    Button("Popover") { showPopover = true }
                    Button("Inspector") { showInspector = true }
                    .popover(isPresented: $showPopover, arrowEdge: .bottom) {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Popover 内容", systemImage: "bubble.left.and.bubble.right")
                                .font(.headline)
                            Text("适合上下文控件与紧凑预览。")
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .frame(width: 260)
                    }
                }
                .sheet(isPresented: $showSheet) {
                    SheetExampleView(title: "Sheet 示例")
                }
                .inspector(isPresented: $showInspector) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Inspector 面板").font(.title2.bold())
                        Text("macOS 上可用 .inspector 展示侧边检查器。")
                            .foregroundStyle(.secondary)
                        Button("关闭") { showInspector = false }
                    }
                    .padding()
                    .inspectorColumnWidth(min: 240, ideal: 280, max: 360)
                }
            }

            DemoCard(title: "Alert 与 ConfirmationDialog", subtitle: "确认与选择") {
                HStack {
                    Button("Alert") { showAlert = true }
                    Button("确认对话框") { showDialog = true }
                }
                .alert("提示", isPresented: $showAlert) {
                    Button("确定") {}
                    Button("取消", role: .cancel) {}
                } message: {
                    Text("Alert 应简洁、低频使用。")
                }
                .confirmationDialog("选择操作", isPresented: $showDialog) {
                    Button("复制") {}
                    Button("归档") {}
                    Button("删除", role: .destructive) {}
                }
            }

            DemoCard(title: "Hover 与 Help", subtitle: "macOS 悬停提示") {
                HStack(spacing: 16) {
                    Button {} label: {
                        Label("悬停我", systemImage: "questionmark.circle")
                    }
                    .help("这是 .help() 修饰符提供的工具提示")
                    .onHover { hovering in
                        // 演示 onHover 回调
                        _ = hovering
                    }
                    Text("鼠标悬停按钮查看帮助")
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}
