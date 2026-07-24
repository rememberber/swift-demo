import SwiftUI

struct InputsFormsShowcase: View {
    @FocusState private var focusedField: Field?
    @State private var name = "张三"
    @State private var email = "zhangsan@example.com"
    @State private var password = "secret"
    @State private var notes = "在此输入多行备注..."
    @State private var launchDate = Date()
    @State private var reviewDate = Date().addingTimeInterval(60 * 60 * 24 * 7)
    @State private var accent = Color.blue
    @State private var notifications = true
    @State private var quantity = 3

    enum Field {
        case name
        case email
    }

    private var emailValid: Bool { email.contains("@") && email.contains(".") }

    var body: some View {
        DemoGrid {
            DemoCard(title: "表单字段", subtitle: "TextField、SecureField、Focus、校验") {
                Form {
                    TextField("姓名", text: $name)
                        .focused($focusedField, equals: .name)
                    TextField("邮箱", text: $email)
                        .focused($focusedField, equals: .email)
                        .textContentType(.emailAddress)
                    SecureField("密码", text: $password)
                    LabeledContent("校验") {
                        Label(
                            emailValid ? "有效" : "无效",
                            systemImage: emailValid ? "checkmark.circle" : "xmark.octagon"
                        )
                        .foregroundStyle(emailValid ? .green : .red)
                    }
                    Button("聚焦邮箱") { focusedField = .email }
                }
                .formStyle(.grouped)
            }

            DemoCard(title: "TextEditor", subtitle: "多行编辑与字数统计") {
                VStack(alignment: .leading) {
                    TextEditor(text: $notes)
                        .font(.body)
                        .frame(minHeight: 140)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(.quaternary))
                    Text("\(notes.count) 字符")
                        .foregroundStyle(.secondary)
                }
            }

            DemoCard(title: "日期与颜色", subtitle: "DatePicker、ColorPicker、Tint") {
                VStack(alignment: .leading, spacing: 16) {
                    DatePicker("上线时间", selection: $launchDate, displayedComponents: [.date, .hourAndMinute])
                    DatePicker("评审日期", selection: $reviewDate, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                    ColorPicker("主题色", selection: $accent)
                    Toggle("推送通知", isOn: $notifications)
                }
                .tint(accent)
            }

            DemoCard(title: "LabeledContent", subtitle: "标签-值布局") {
                Form {
                    LabeledContent("用户名", value: name)
                    LabeledContent("数量") {
                        Stepper("\(quantity)", value: $quantity, in: 1...10)
                    }
                    LabeledContent("状态") {
                        Text(notifications ? "开启" : "关闭")
                            .foregroundStyle(notifications ? .green : .secondary)
                    }
                }
                .formStyle(.grouped)
            }
        }
    }
}

struct CollectionsShowcase: View {
    @State private var selectedPerson: Person.ID?
    @State private var expanded = true
    @State private var sortOrder = [KeyPathComparator(\Person.name)]

    private let people = Person.samples
    private let tree = Topic.samples

    var body: some View {
        DemoGrid {
            DemoCard(title: "List", subtitle: "选择、Section、Swipe Actions") {
                List(selection: $selectedPerson) {
                    Section("团队") {
                        ForEach(people) { person in
                            Label(person.name, systemImage: person.symbol)
                                .badge(person.score)
                                .tag(person.id)
                                .swipeActions(edge: .trailing) {
                                    Button("删除", role: .destructive) {}
                                    Button("编辑") {}
                                }
                        }
                    }
                }
                .frame(height: 240)
            }

            DemoCard(title: "Table", subtitle: "macOS 表格与 Gauge 列") {
                Table(people, sortOrder: $sortOrder) {
                    TableColumn("姓名", value: \.name)
                    TableColumn("角色", value: \.role)
                    TableColumn("得分") { person in
                        Gauge(value: Double(person.score), in: 0...100) {
                            Text("\(person.score)")
                        }
                        .gaugeStyle(.linearCapacity)
                    }
                }
                .frame(height: 260)
            }

            DemoCard(title: "Disclosure 与 Outline", subtitle: "层级内容") {
                VStack(alignment: .leading, spacing: 12) {
                    DisclosureGroup("组件分类", isExpanded: $expanded) {
                        OutlineGroup(tree, children: \.children) { topic in
                            Label(topic.title, systemImage: topic.symbol)
                        }
                        .padding(.leading, 8)
                    }
                }
            }

            DemoCard(title: "ScrollView + LazyVStack", subtitle: "懒加载垂直列表") {
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(0..<20, id: \.self) { index in
                            HStack {
                                Image(systemName: "doc.text")
                                    .foregroundStyle(.blue)
                                Text("文档 #\(index + 1)")
                                Spacer()
                                Text("v1.\(index)")
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 6)
                            Divider()
                        }
                    }
                }
                .frame(height: 200)
            }
        }
    }
}

struct LayoutShowcase: View {
    let columns = [GridItem(.adaptive(minimum: 110), spacing: 12)]

    var body: some View {
        DemoGrid {
            DemoCard(title: "Stacks", subtitle: "HStack、VStack、ZStack") {
                VStack(spacing: 16) {
                    HStack {
                        Pill("Leading", .blue)
                        Spacer()
                        Pill("Trailing", .green)
                    }
                    ZStack {
                        RoundedRectangle(cornerRadius: 10).fill(.purple.opacity(0.15))
                        Circle().fill(.purple.opacity(0.35)).frame(width: 86)
                        Text("ZStack").bold()
                    }
                    .frame(height: 130)
                }
            }

            DemoCard(title: "LazyVGrid", subtitle: "自适应网格") {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(0..<12) { index in
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(hue: Double(index) / 12, saturation: 0.55, brightness: 0.85).gradient)
                            .frame(height: 72)
                            .overlay(Text("#\(index + 1)").bold().foregroundStyle(.white))
                    }
                }
            }

            DemoCard(title: "Grid", subtitle: "原生 Grid 行列") {
                Grid(alignment: .leading, horizontalSpacing: 14, verticalSpacing: 12) {
                    GridRow {
                        Text("方案").bold()
                        Text("用户").bold()
                        Text("存储").bold()
                    }
                    Divider().gridCellColumns(3)
                    GridRow {
                        Text("入门")
                        Text("3")
                        Text("10 GB")
                    }
                    GridRow {
                        Text("团队")
                        Text("25")
                        Text("1 TB")
                    }
                    GridRow {
                        Text("企业")
                        Text("∞")
                        Text("定制")
                    }
                }
            }

            DemoCard(title: "ViewThatFits", subtitle: "响应式备选布局") {
                ViewThatFits(in: .horizontal) {
                    Label("宽容器下显示完整工具栏标题", systemImage: "rectangle.expand.vertical")
                    Label("紧凑标题", systemImage: "rectangle.compress.vertical")
                    Image(systemName: "rectangle.compress.vertical")
                }
                .font(.title3)
                .frame(maxWidth: .infinity, alignment: .leading)
            }

            DemoCard(title: "Spacer 与 Divider", subtitle: "间距与分隔") {
                VStack(spacing: 0) {
                    HStack {
                        Text("左")
                        Spacer()
                        Text("右")
                    }
                    Divider().padding(.vertical, 12)
                    HStack {
                        Text("区块 A")
                        Divider()
                        Text("区块 B")
                    }
                }
            }
        }
    }
}
