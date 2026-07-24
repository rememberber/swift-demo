import SwiftUI

struct TextMediaShowcase: View {
    @State private var useLargeType = false
    @State private var markdownEnabled = true

    var body: some View {
        DemoGrid {
            DemoCard(title: "文本样式", subtitle: "Font、层级、行数限制、可选中") {
                VStack(alignment: .leading, spacing: 10) {
                    Text("大标题 Large Title").font(.largeTitle.bold())
                    Text("标题 Title · 副标题 Subheadline · 正文 Body · 说明 Caption")
                        .font(.title3)
                    Text("支持文本选择，方便复制 API 示例。")
                        .textSelection(.enabled)
                        .foregroundStyle(.secondary)
                    Text("等宽字体: let view = Text(\"Hello\")")
                        .font(.system(.body, design: .monospaced))
                    Toggle("放大示例文字", isOn: $useLargeType)
                    Text("状态驱动的动态字体")
                        .font(useLargeType ? .title.bold() : .body)
                        .animation(.spring, value: useLargeType)
                }
            }

            DemoCard(title: "AttributedString", subtitle: "富文本与 Markdown") {
                VStack(alignment: .leading, spacing: 12) {
                    Toggle("启用 Markdown 渲染", isOn: $markdownEnabled)
                    if markdownEnabled {
                        Text(try! AttributedString(markdown: "**SwiftUI** 支持 *AttributedString* 与 [链接](https://developer.apple.com/swiftui/)"))
                    } else {
                        Text("纯文本模式")
                    }
                    Text("自定义 AttributedString")
                        .font(.headline)
                    + Text(" + ")
                        .foregroundColor(.orange)
                    + Text("组合")
                        .underline()
                }
            }

            DemoCard(title: "图片与符号", subtitle: "SF Symbols、渲染模式、AsyncImage") {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 18) {
                        Image(systemName: "cloud.sun.rain.fill")
                            .symbolRenderingMode(.multicolor)
                            .font(.system(size: 44))
                        Image(systemName: "person.3.sequence.fill")
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(.orange, .blue)
                            .font(.system(size: 44))
                        Image(systemName: "wifi.router")
                            .symbolVariant(.circle.fill)
                            .font(.system(size: 44))
                        Image(systemName: "heart.fill")
                            .symbolEffect(.pulse, options: .repeating)
                            .font(.system(size: 44))
                            .foregroundStyle(.pink)
                    }
                    AsyncImage(url: URL(string: "https://developer.apple.com/assets/elements/icons/swiftui/swiftui-96x96_2x.png")) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                        case .success(let image):
                            image.resizable().scaledToFit()
                        case .failure:
                            Image(systemName: "photo.badge.exclamationmark")
                                .foregroundStyle(.secondary)
                        @unknown default:
                            EmptyView()
                        }
                    }
                    .frame(width: 96, height: 96)
                    .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 8))
                }
            }

            DemoCard(title: "Label 与 Badge", subtitle: "状态标签与角标") {
                VStack(alignment: .leading, spacing: 12) {
                    Label("已同步", systemImage: "checkmark.icloud.fill")
                        .foregroundStyle(.green)
                    Label("待审核", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(.orange)
                    Label {
                        Text("复杂 Label")
                    } icon: {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                    }
                    HStack(spacing: 20) {
                        Text("收件箱").badge(12)
                        Text("通知").badge("NEW")
                        Text("消息").badge(0)
                    }
                    .font(.title3)
                }
            }

            DemoCard(title: "ContentUnavailableView", subtitle: "空状态占位") {
                ContentUnavailableView {
                    Label("暂无数据", systemImage: "tray")
                } description: {
                    Text("列表为空时的友好提示。")
                } actions: {
                    Button("刷新") {}
                }
                .frame(height: 180)
            }
        }
    }
}

struct ControlsShowcase: View {
    @State private var isOn = true
    @State private var volume = 0.62
    @State private var count = 4
    @State private var flavor = "薄荷"
    @State private var mode = "预览"
    @State private var rating = 3
    @State private var isEditing = false

    private let flavors = ["香草", "薄荷", "芒果", "芝麻"]
    private let modes = ["编辑", "预览", "分享"]

    var body: some View {
        DemoGrid {
            DemoCard(title: "Button", subtitle: "角色、图标、ControlGroup、Menu") {
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Button("默认") {}
                        Button(role: .destructive) {
                        } label: {
                            Label("删除", systemImage: "trash")
                        }
                        Button {} label: {
                            Label("上传", systemImage: "arrow.up.circle.fill")
                        }
                        .buttonStyle(.borderedProminent)
                        Button {} label: {
                            Label("边框", systemImage: "square.and.pencil")
                        }
                        .buttonStyle(.bordered)
                    }
                    ControlGroup {
                        Button {} label: { Label("后退", systemImage: "chevron.left") }
                        Button {} label: { Label("前进", systemImage: "chevron.right") }
                        Button {} label: { Label("刷新", systemImage: "arrow.clockwise") }
                    }
                    Menu("导出") {
                        Button("PDF", systemImage: "doc.richtext") {}
                        Button("图片", systemImage: "photo") {}
                        Divider()
                        Button("归档", systemImage: "archivebox") {}
                    }
                }
            }

            DemoCard(title: "Picker", subtitle: "Segmented、Menu、Radio") {
                VStack(alignment: .leading, spacing: 16) {
                    Picker("模式", selection: $mode) {
                        ForEach(modes, id: \.self) { Text($0) }
                    }
                    .pickerStyle(.segmented)

                    Picker("口味", selection: $flavor) {
                        ForEach(flavors, id: \.self) { Text($0) }
                    }

                    Picker("评分", selection: $rating) {
                        ForEach(1...5, id: \.self) { value in
                            Label("\(value)", systemImage: "star.fill")
                        }
                    }
                    .pickerStyle(.radioGroup)
                }
            }

            DemoCard(title: "连续控件", subtitle: "Toggle、Slider、Stepper") {
                VStack(alignment: .leading, spacing: 16) {
                    Toggle("高级模式", isOn: $isOn)
                    Toggle("编辑中", isOn: $isEditing)
                        .toggleStyle(.switch)
                    LabeledContent("音量") {
                        Slider(value: $volume, in: 0...1)
                            .frame(width: 220)
                    }
                    ProgressView(value: volume)
                    Stepper("份数: \(count)", value: $count, in: 1...20)
                }
            }

            DemoCard(title: "Link 与 ShareLink", subtitle: "外链与系统分享") {
                VStack(alignment: .leading, spacing: 12) {
                    Link(destination: URL(string: "https://developer.apple.com/xcode/swiftui/")!) {
                        Label("SwiftUI 文档", systemImage: "safari")
                    }
                    ShareLink(item: URL(string: "https://developer.apple.com/swift/")!) {
                        Label("分享 Swift", systemImage: "square.and.arrow.up")
                    }
                    ShareLink(
                        item: "SwiftUI 组件演示",
                        subject: Text("推荐"),
                        message: Text("看看这个 demo")
                    ) {
                        Label("分享文本", systemImage: "text.quote")
                    }
                }
            }

            DemoCard(title: "黄色光晕按钮", subtitle: "多层 shadow 叠加 + 自定义 ButtonStyle") {
                VStack(alignment: .leading, spacing: 20) {
                    HStack(spacing: 28) {
                        YellowGlowButton(title: "静态光晕") {}
                        YellowGlowButton(title: "呼吸光晕", pulsing: true) {}
                    }
                    .padding(.vertical, 8)
                    CodeSnippet(text: """
                    .shadow(color: .yellow.opacity(0.75), radius: 10)
                    .shadow(color: .yellow.opacity(0.55), radius: 16)
                    .shadow(color: .orange.opacity(0.35), radius: 22)
                    """)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}
