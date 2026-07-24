import SwiftUI

struct StateManagementShowcase: View {
    @State private var store = CounterStore()
    @State private var bindingDemo = "双向绑定"
    @AppStorage("demo.feature.enabled") private var featureEnabled = true

    var body: some View {
        DemoGrid {
            DemoCard(title: "@Observable", subtitle: "Swift 观察宏与 @State 持有") {
                VStack(alignment: .leading, spacing: 14) {
                    Text("计数: \(store.count)")
                        .font(.title.monospacedDigit())
                    HStack {
                        Button("-") { store.decrement() }
                        Button("+") { store.increment() }
                        Button("重置", role: .destructive) { store.reset() }
                    }
                    if !store.history.isEmpty {
                        Text("最近操作").font(.caption.bold())
                        ForEach(store.history.suffix(3).reversed(), id: \.self) { entry in
                            Text(entry).font(.caption).foregroundStyle(.secondary)
                        }
                    }
                    CodeSnippet(text: "@Observable class CounterStore { var count = 0 }")
                }
            }

            DemoCard(title: "@Binding", subtitle: "子视图双向绑定") {
                BindingDemoParent(text: $bindingDemo)
            }

            DemoCard(title: "@AppStorage", subtitle: "UserDefaults 持久化") {
                VStack(alignment: .leading, spacing: 12) {
                    Toggle("功能开关（重启后保留）", isOn: $featureEnabled)
                    Text("键名: demo.feature.enabled")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            DemoCard(title: "onChange", subtitle: "值变化回调") {
                OnChangeDemoView()
            }

            DemoCard(title: "EquatableView", subtitle: "减少不必要重绘") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("使用 .equatable() 或 Equatable 协议优化性能")
                        .foregroundStyle(.secondary)
                    ExpensiveCounterView(count: store.count)
                        .equatable()
                }
            }
        }
    }
}

private struct BindingDemoParent: View {
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            TextField("父视图状态", text: $text)
            BindingDemoChild(text: $text)
        }
    }
}

private struct BindingDemoChild: View {
    @Binding var text: String

    var body: some View {
        HStack {
            Text("子视图:")
            TextField("同步编辑", text: $text)
                .textFieldStyle(.roundedBorder)
                .frame(maxWidth: 200)
        }
    }
}

private struct OnChangeDemoView: View {
    @State private var input = ""
    @State private var log: [String] = []

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            TextField("输入触发 onChange", text: $input)
                .textFieldStyle(.roundedBorder)
            ForEach(log.suffix(3).reversed(), id: \.self) { entry in
                Text(entry).font(.caption).foregroundStyle(.secondary)
            }
        }
        .onChange(of: input) { _, newValue in
            log.append("变为 \"\(newValue)\" @ \(Date().formatted(date: .omitted, time: .standard))")
        }
    }
}

private struct ExpensiveCounterView: View, Equatable {
    let count: Int

    static func == (lhs: ExpensiveCounterView, rhs: ExpensiveCounterView) -> Bool {
        lhs.count == rhs.count
    }

    var body: some View {
        Label("Equatable 计数显示: \(count)", systemImage: "bolt.fill")
            .padding(8)
            .background(.yellow.opacity(0.2), in: RoundedRectangle(cornerRadius: 8))
    }
}

struct AccessibilityShowcase: View {
    @State private var rating = 3

    var body: some View {
        DemoGrid {
            DemoCard(title: "accessibilityLabel", subtitle: "VoiceOver 朗读标签") {
                Button {} label: {
                    Image(systemName: "trash")
                }
                .accessibilityLabel("删除项目")
                .help("图标按钮应提供 accessibilityLabel")
            }

            DemoCard(title: "accessibilityHint", subtitle: "操作提示") {
                Button("提交") {}
                    .accessibilityHint("双击提交当前表单")
            }

            DemoCard(title: "accessibilityValue", subtitle: "动态值描述") {
                Slider(value: Binding(
                    get: { Double(rating) },
                    set: { rating = Int($0.rounded()) }
                ), in: 1...5, step: 1)
                .accessibilityValue("\(rating) 星，最高 5 星")
            }

            DemoCard(title: "accessibilitySortPriority", subtitle: "朗读顺序") {
                VStack(alignment: .leading) {
                    Text("第三").accessibilitySortPriority(1)
                    Text("第一").accessibilitySortPriority(3)
                    Text("第二").accessibilitySortPriority(2)
                }
            }

            DemoCard(title: "accessibilityHidden", subtitle: "装饰元素隐藏") {
                HStack {
                    Label("可见", systemImage: "eye")
                    Image(systemName: "sparkles")
                        .accessibilityHidden(true)
                    Text("（装饰图标已对 VoiceOver 隐藏）")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
    }
}

struct ContainersShowcase: View {
    @State private var triggerFeedback = false
    @State private var showEmpty = true

    var body: some View {
        DemoGrid {
            DemoCard(title: "GroupBox", subtitle: "分组容器") {
                GroupBox {
                    VStack(alignment: .leading) {
                        Label("网络", systemImage: "wifi")
                        Label("蓝牙", systemImage: "antenna.radiowaves.left.and.right")
                    }
                } label: {
                    Label("连接", systemImage: "link")
                        .font(.headline)
                }
            }

            DemoCard(title: "ControlGroup", subtitle: "控件组合") {
                ControlGroup {
                    Button {} label: { Label("加粗", systemImage: "bold") }
                    Button {} label: { Label("斜体", systemImage: "italic") }
                    Button {} label: { Label("下划线", systemImage: "underline") }
                }
                ControlGroup {
                    Button {} label: { Image(systemName: "text.alignleft") }
                    Button {} label: { Image(systemName: "text.aligncenter") }
                    Button {} label: { Image(systemName: "text.alignright") }
                }
            }

            DemoCard(title: "SensoryFeedback", subtitle: "触觉/反馈（支持平台生效）") {
                VStack(spacing: 12) {
                    Button("触发 Success 反馈") {
                        triggerFeedback.toggle()
                    }
                    .sensoryFeedback(.success, trigger: triggerFeedback)
                    Text("macOS 上部分反馈类型可能无触觉，但 API 一致。")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            DemoCard(title: "Empty State 切换", subtitle: "ContentUnavailableView 动态展示") {
                VStack {
                    Toggle("显示空状态", isOn: $showEmpty)
                    if showEmpty {
                        ContentUnavailableView.search(text: "无匹配结果")
                            .frame(height: 140)
                    } else {
                        List(Person.samples) { person in
                            Text(person.name)
                        }
                        .frame(height: 140)
                    }
                }
            }

            DemoCard(title: "Section 与 Form", subtitle: "结构化表单容器") {
                Form {
                    Section("账户") {
                        TextField("用户名", text: .constant("demo"))
                    }
                    Section {
                        Toggle("订阅", isOn: .constant(true))
                    } footer: {
                        Text("Footer 说明文字")
                    }
                }
                .formStyle(.grouped)
                .frame(height: 200)
            }
        }
    }
}
