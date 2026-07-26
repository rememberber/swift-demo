import SwiftUI

@main
struct SwiftComponentGalleryApp: App {
    var body: some Scene {
        WindowGroup {
            GalleryRootView()
                .frame(minWidth: 1180, minHeight: 760)
        }
        .commands {
            SidebarCommands()
        }
    }
}

enum GallerySection: String, CaseIterable, Identifiable {
    case overview = "Overview"
    case styles = "Themes & Styles"
    case textMedia = "Text & Media"
    case controls = "Controls"
    case inputs = "Inputs & Forms"
    case collections = "Lists & Tables"
    case layout = "Layout"
    case data = "Progress & Data"
    case drawing = "Canvas & Motion"
    case presentation = "Presentation"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .overview: "sparkles"
        case .styles: "paintpalette.fill"
        case .textMedia: "textformat.size"
        case .controls: "slider.horizontal.3"
        case .inputs: "keyboard"
        case .collections: "list.bullet.rectangle"
        case .layout: "square.grid.3x3"
        case .data: "chart.bar.xaxis"
        case .drawing: "paintbrush.pointed"
        case .presentation: "rectangle.on.rectangle"
        }
    }
}

struct GalleryRootView: View {
    @State private var selection: GallerySection? = .overview
    @State private var query = ""
    @AppStorage("gallery.selectedTheme") private var selectedThemeID = GalleryTheme.aurora.rawValue

    private var selectedTheme: GalleryTheme {
        GalleryTheme(rawValue: selectedThemeID) ?? .aurora
    }

    private var style: GalleryStyleDefinition {
        selectedTheme.definition
    }

    private var sections: [GallerySection] {
        guard !query.isEmpty else { return GallerySection.allCases }
        return GallerySection.allCases.filter {
            $0.rawValue.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        NavigationSplitView {
            List(sections, selection: $selection) { section in
                Label(section.rawValue, systemImage: section.symbol)
                    .tag(section)
            }
            .navigationTitle("SwiftUI Demo")
            .searchable(text: $query, prompt: "Search components")
            .toolbar {
                ToolbarItem {
                    Button {
                        selection = .overview
                    } label: {
                        Label("Home", systemImage: "house")
                    }
                    .help("Back to overview")
                }
            }
        } detail: {
            ZStack {
                style.backgroundTint
                    .opacity(style.backgroundTintOpacity)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: style.spacing + 6) {
                        HeaderView(section: selection ?? .overview)
                        selectedContent
                    }
                    .padding(28)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        }
        .toolbar {
            ToolbarItem {
                ThemePicker(selection: $selectedThemeID)
            }
        }
        .galleryTheme(selectedTheme)
        .animation(.easeInOut(duration: 0.22), value: selectedThemeID)
    }

    @ViewBuilder
    private var selectedContent: some View {
        switch selection ?? .overview {
        case .overview: OverviewShowcase { section in
            selection = section
        }
        case .styles: ThemeStylesShowcase(selectedThemeID: $selectedThemeID)
        case .textMedia: TextMediaShowcase()
        case .controls: ControlsShowcase()
        case .inputs: InputsFormsShowcase()
        case .collections: CollectionsShowcase()
        case .layout: LayoutShowcase()
        case .data: ProgressDataShowcase()
        case .drawing: CanvasMotionShowcase()
        case .presentation: PresentationShowcase()
        }
    }
}

struct HeaderView: View {
    let section: GallerySection
    @Environment(\.galleryStyle) private var style

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: section.symbol)
                .font(.system(size: 36, weight: .semibold))
                .symbolRenderingMode(.hierarchical)
                .foregroundStyle(style.accent)
                .frame(width: 58, height: 58)
                .background(
                    style.accent.opacity(0.11),
                    in: RoundedRectangle(cornerRadius: style.controlCornerRadius)
                )

            VStack(alignment: .leading, spacing: 4) {
                Text(section.rawValue)
                    .font(.largeTitle.bold())
                Text("A compact, runnable reference of practical SwiftUI components and states.")
                    .foregroundStyle(.secondary)
            }
        }
    }
}

struct DemoCard<Content: View>: View {
    let title: String
    let subtitle: String
    @ViewBuilder var content: Content
    @Environment(\.galleryStyle) private var style

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.headline)
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Divider()
            content
        }
        .padding(style.spacing)
        .background {
            RoundedRectangle(cornerRadius: style.cornerRadius)
                .fill(.regularMaterial)
                .overlay {
                    RoundedRectangle(cornerRadius: style.cornerRadius)
                        .fill(style.surfaceTint.opacity(style.surfaceTintOpacity))
                }
        }
        .overlay {
            RoundedRectangle(cornerRadius: style.cornerRadius)
                .stroke(style.surfaceBorder.opacity(style.surfaceBorderOpacity))
            RoundedRectangle(cornerRadius: style.cornerRadius)
                .inset(by: 1)
                .stroke(style.bevelGradient)
        }
        .shadow(
            color: (style.surfaceTreatment == .tactile ? Color.black : style.accent)
                .opacity(style.surfaceShadowOpacity),
            radius: style.shadowRadius,
            y: style.shadowRadius * 0.35
        )
    }
}

struct OverviewShowcase: View {
    let onSelect: (GallerySection) -> Void
    @Environment(\.galleryStyle) private var style

    var body: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 240), spacing: 16)], spacing: 16) {
            ForEach(GallerySection.allCases) { section in
                Button {
                    onSelect(section)
                } label: {
                    DemoCard(title: section.rawValue, subtitle: "Open component family") {
                        HStack {
                            Image(systemName: section.symbol)
                                .font(.title)
                                .foregroundStyle(style.accent)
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

struct TextMediaShowcase: View {
    @State private var useLargeType = false
    @Environment(\.galleryStyle) private var style

    var body: some View {
        DemoGrid {
            DemoCard(title: "Text styles", subtitle: "Font, hierarchy, line limit, selection") {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Large title").font(.largeTitle.bold())
                    Text("Title, headline, subheadline, body, caption").font(.title3)
                    Text("Selectable text helps demos double as references.")
                        .textSelection(.enabled)
                        .foregroundStyle(.secondary)
                    Text("Monospaced code: let view = Text(\"Hello\")")
                        .font(.system(.body, design: .monospaced))
                    Toggle("Use larger sample", isOn: $useLargeType)
                    Text("Dynamic state-driven type")
                        .font(useLargeType ? .title.bold() : .body)
                        .animation(.spring, value: useLargeType)
                }
            }

            DemoCard(title: "Images and symbols", subtitle: "SF Symbols, rendering modes, AsyncImage placeholder") {
                VStack(alignment: .leading, spacing: 14) {
                    HStack(spacing: 18) {
                        Image(systemName: "cloud.sun.rain.fill")
                            .symbolRenderingMode(.multicolor)
                            .font(.system(size: 48))
                        Image(systemName: "person.3.sequence.fill")
                            .symbolRenderingMode(.palette)
                            .foregroundStyle(style.secondaryAccent, style.accent)
                            .font(.system(size: 48))
                        Image(systemName: "wifi.router")
                            .symbolVariant(.circle.fill)
                            .font(.system(size: 48))
                    }
                    AsyncImage(url: URL(string: "https://developer.apple.com/assets/elements/icons/swiftui/swiftui-96x96_2x.png")) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                        case .success(let image):
                            image.resizable().scaledToFit()
                        case .failure:
                            Image(systemName: "photo.badge.exclamationmark")
                        @unknown default:
                            EmptyView()
                        }
                    }
                    .frame(width: 96, height: 96)
                    .background(
                        .thinMaterial,
                        in: RoundedRectangle(cornerRadius: style.controlCornerRadius)
                    )
                }
            }

            DemoCard(title: "Labels and badges", subtitle: "Common status language") {
                VStack(alignment: .leading, spacing: 12) {
                    Label("Synced", systemImage: "checkmark.icloud.fill")
                        .foregroundStyle(style.success)
                    Label("Needs review", systemImage: "exclamationmark.triangle.fill")
                        .foregroundStyle(style.warning)
                    HStack {
                        Text("Inbox").badge(12)
                        Text("Alerts").badge("new")
                    }
                    .font(.title3)
                }
            }
        }
    }
}

struct ControlsShowcase: View {
    @State private var isOn = true
    @State private var volume = 0.62
    @State private var count = 4
    @State private var flavor = "Mint"
    @State private var mode = "Preview"
    @State private var rating = 3

    private let flavors = ["Vanilla", "Mint", "Mango", "Sesame"]
    private let modes = ["Edit", "Preview", "Share"]

    var body: some View {
        DemoGrid {
            DemoCard(title: "Buttons", subtitle: "Roles, icons, control groups, menus") {
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Button("Default") {}
                        Button(role: .destructive) {
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                        Button {
                        } label: {
                            Label("Upload", systemImage: "arrow.up.circle.fill")
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    ControlGroup {
                        Button { } label: { Label("Back", systemImage: "chevron.left") }
                        Button { } label: { Label("Forward", systemImage: "chevron.right") }
                        Button { } label: { Label("Reload", systemImage: "arrow.clockwise") }
                    }
                    Menu("Export") {
                        Button("PDF", systemImage: "doc.richtext") {}
                        Button("Image", systemImage: "photo") {}
                        Divider()
                        Button("Archive", systemImage: "archivebox") {}
                    }
                }
            }

            DemoCard(title: "Pickers", subtitle: "Segmented, menu, radio-style options") {
                VStack(alignment: .leading, spacing: 16) {
                    Picker("Mode", selection: $mode) {
                        ForEach(modes, id: \.self) { Text($0) }
                    }
                    .pickerStyle(.segmented)

                    Picker("Flavor", selection: $flavor) {
                        ForEach(flavors, id: \.self) { Text($0) }
                    }

                    Picker("Rating", selection: $rating) {
                        ForEach(1...5, id: \.self) { value in
                            Label("\(value)", systemImage: "star.fill")
                        }
                    }
                    .pickerStyle(.radioGroup)
                }
            }

            DemoCard(title: "Continuous controls", subtitle: "Toggle, slider, stepper") {
                VStack(alignment: .leading, spacing: 16) {
                    Toggle("Enable advanced mode", isOn: $isOn)
                    LabeledContent("Volume") {
                        Slider(value: $volume)
                            .frame(width: 220)
                    }
                    ProgressView(value: volume)
                    Stepper("Copies: \(count)", value: $count, in: 1...20)
                }
            }

            DemoCard(title: "Links and share", subtitle: "External navigation controls") {
                VStack(alignment: .leading, spacing: 12) {
                    Link(destination: URL(string: "https://developer.apple.com/xcode/swiftui/")!) {
                        Label("SwiftUI documentation", systemImage: "safari")
                    }
                    ShareLink(item: URL(string: "https://developer.apple.com/swift/")!) {
                        Label("Share Swift", systemImage: "square.and.arrow.up")
                    }
                }
            }
        }
    }
}

struct InputsFormsShowcase: View {
    @FocusState private var focusedField: Field?
    @State private var name = "Taylor"
    @State private var email = "taylor@example.com"
    @State private var password = "secret"
    @State private var notes = "Write multiline notes here."
    @State private var launchDate = Date()
    @State private var reviewDate = Date().addingTimeInterval(60 * 60 * 24 * 7)
    @State private var accent = Color.blue
    @State private var overridesThemeAccent = false
    @State private var notifications = true
    @Environment(\.galleryStyle) private var style

    enum Field {
        case name
        case email
    }

    var body: some View {
        DemoGrid {
            DemoCard(title: "Form fields", subtitle: "TextField, SecureField, focus, validation") {
                Form {
                    TextField("Name", text: $name)
                        .focused($focusedField, equals: .name)
                    TextField("Email", text: $email)
                        .focused($focusedField, equals: .email)
                    SecureField("Password", text: $password)
                    LabeledContent("Status") {
                        Label(email.contains("@") ? "Valid" : "Invalid", systemImage: email.contains("@") ? "checkmark.circle" : "xmark.octagon")
                            .foregroundStyle(email.contains("@") ? style.success : style.danger)
                    }
                    Button("Focus email") {
                        focusedField = .email
                    }
                }
                .formStyle(.grouped)
            }

            DemoCard(title: "Text editor", subtitle: "Multiline editing and live count") {
                VStack(alignment: .leading) {
                    TextEditor(text: $notes)
                        .font(.body)
                        .frame(minHeight: 140)
                        .overlay {
                            RoundedRectangle(cornerRadius: style.controlCornerRadius)
                                .stroke(style.accent.opacity(0.2))
                        }
                    Text("\(notes.count) characters")
                        .foregroundStyle(.secondary)
                }
            }

            DemoCard(title: "Date and color", subtitle: "DatePicker, ColorPicker, tint") {
                VStack(alignment: .leading, spacing: 16) {
                    DatePicker("Launch date", selection: $launchDate, displayedComponents: [.date, .hourAndMinute])
                    DatePicker("Review date", selection: $reviewDate, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                    Toggle("Override theme accent", isOn: $overridesThemeAccent)
                    ColorPicker("Local accent", selection: $accent)
                        .disabled(!overridesThemeAccent)
                    Toggle("Send notifications", isOn: $notifications)
                }
                .tint(overridesThemeAccent ? accent : style.accent)
            }
        }
    }
}

struct CollectionsShowcase: View {
    @State private var selectedPerson: Person.ID?
    @State private var expanded = true

    private let people = Person.samples
    private let tree = Topic.samples

    var body: some View {
        DemoGrid {
            DemoCard(title: "List", subtitle: "Selection, swipe-like actions, section headers") {
                List(selection: $selectedPerson) {
                    Section("Team") {
                        ForEach(people) { person in
                            Label(person.name, systemImage: person.symbol)
                                .badge(person.score)
                                .tag(person.id)
                        }
                    }
                }
                .frame(height: 220)
            }

            DemoCard(title: "Table", subtitle: "Sortable-looking desktop data") {
                Table(people) {
                    TableColumn("Name", value: \.name)
                    TableColumn("Role", value: \.role)
                    TableColumn("Score") { person in
                        Gauge(value: Double(person.score), in: 0...100) {
                            Text("\(person.score)")
                        }
                        .gaugeStyle(.linearCapacity)
                    }
                }
                .frame(height: 240)
            }

            DemoCard(title: "Disclosure and outline", subtitle: "Hierarchical content") {
                VStack(alignment: .leading, spacing: 12) {
                    DisclosureGroup("Component taxonomy", isExpanded: $expanded) {
                        OutlineGroup(tree, children: \.children) { topic in
                            Label(topic.title, systemImage: topic.symbol)
                        }
                        .padding(.leading, 8)
                    }
                }
            }
        }
    }
}

struct LayoutShowcase: View {
    let columns = [GridItem(.adaptive(minimum: 110), spacing: 12)]
    @Environment(\.galleryStyle) private var style

    var body: some View {
        DemoGrid {
            DemoCard(title: "Stacks", subtitle: "HStack, VStack, ZStack alignment") {
                VStack(spacing: 16) {
                    HStack {
                        Pill("Leading", style.accent)
                        Spacer()
                        Pill("Trailing", style.success)
                    }
                    ZStack {
                        RoundedRectangle(cornerRadius: style.controlCornerRadius)
                            .fill(style.secondaryAccent.opacity(0.15))
                        Circle()
                            .fill(style.secondaryAccent.opacity(0.35))
                            .frame(width: 86)
                        Text("ZStack").bold()
                    }
                    .frame(height: 130)
                }
            }

            DemoCard(title: "Lazy grids", subtitle: "Adaptive, responsive tiles") {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(0..<12) { index in
                        RoundedRectangle(cornerRadius: style.controlCornerRadius)
                            .fill(style.palette[index % style.palette.count].gradient)
                            .frame(height: 72)
                            .overlay(Text("#\(index + 1)").bold().foregroundStyle(.white))
                    }
                }
            }

            DemoCard(title: "Grid", subtitle: "Native Grid rows and columns") {
                Grid(alignment: .leading, horizontalSpacing: 14, verticalSpacing: 12) {
                    GridRow {
                        Text("Plan").bold()
                        Text("Users").bold()
                        Text("Storage").bold()
                    }
                    Divider().gridCellColumns(3)
                    GridRow {
                        Text("Starter")
                        Text("3")
                        Text("10 GB")
                    }
                    GridRow {
                        Text("Team")
                        Text("25")
                        Text("1 TB")
                    }
                }
            }

            DemoCard(title: "ViewThatFits", subtitle: "Responsive text alternatives") {
                ViewThatFits(in: .horizontal) {
                    Label("The full toolbar title fits in wide containers", systemImage: "rectangle.expand.vertical")
                    Label("Compact title", systemImage: "rectangle.compress.vertical")
                    Image(systemName: "rectangle.compress.vertical")
                }
                .font(.title3)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
}

struct ProgressDataShowcase: View {
    @State private var progress = 0.68
    private let bars: [Double] = [0.32, 0.74, 0.51, 0.9, 0.63, 0.45, 0.82]
    @Environment(\.galleryStyle) private var style

    var body: some View {
        DemoGrid {
            DemoCard(title: "Progress", subtitle: "Linear, circular, indeterminate") {
                VStack(alignment: .leading, spacing: 16) {
                    ProgressView(value: progress)
                    Slider(value: $progress)
                    HStack {
                        ProgressView(value: progress)
                            .progressViewStyle(.circular)
                        ProgressView()
                        Text("\(Int(progress * 100))%")
                            .monospacedDigit()
                    }
                }
            }

            DemoCard(title: "Gauges", subtitle: "Capacity and accessory styles") {
                HStack(spacing: 28) {
                    Gauge(value: progress) {
                        Text("CPU")
                    }
                    .gaugeStyle(.accessoryCircularCapacity)
                    Gauge(value: progress) {
                        Text("Disk")
                    }
                    .gaugeStyle(.accessoryLinearCapacity)
                    Gauge(value: progress, in: 0...1) {
                        Text("Load")
                    } currentValueLabel: {
                        Text(progress, format: .percent)
                    }
                    .gaugeStyle(.linearCapacity)
                }
            }

            DemoCard(title: "Lightweight chart", subtitle: "Shape-based bars without dependencies") {
                HStack(alignment: .bottom, spacing: 10) {
                    ForEach(Array(bars.enumerated()), id: \.offset) { index, value in
                        VStack {
                            RoundedRectangle(cornerRadius: style.controlCornerRadius)
                                .fill(index == 3 ? style.secondaryAccent : style.accent)
                                .frame(width: 32, height: max(18, value * 150))
                            Text("D\(index + 1)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .frame(height: 190, alignment: .bottomLeading)
            }
        }
    }
}

struct CanvasMotionShowcase: View {
    @State private var animate = false
    @Environment(\.galleryStyle) private var style

    var body: some View {
        DemoGrid {
            DemoCard(title: "Canvas", subtitle: "Immediate-mode drawing") {
                Canvas { context, size in
                    let rect = CGRect(origin: .zero, size: size).insetBy(dx: 12, dy: 12)
                    context.stroke(
                        Path(roundedRect: rect, cornerRadius: style.cornerRadius),
                        with: .color(style.accent),
                        lineWidth: 3
                    )
                    for index in 0..<8 {
                        let fraction = Double(index) / 8
                        let x = rect.minX + rect.width * fraction
                        let y = rect.midY + sin(fraction * .pi * 2) * 42
                        let dot = CGRect(x: x, y: y, width: 18, height: 18)
                        context.fill(
                            Path(ellipseIn: dot),
                            with: .color(style.secondaryAccent)
                        )
                    }
                }
                .frame(height: 220)
            }

            DemoCard(title: "TimelineView", subtitle: "Time-driven rendering") {
                TimelineView(.animation) { timeline in
                    let seconds = timeline.date.timeIntervalSinceReferenceDate
                    let angle = Angle.degrees(seconds.truncatingRemainder(dividingBy: 6) / 6 * 360)
                    ZStack {
                        Circle().stroke(.quaternary, lineWidth: 16)
                        Circle()
                            .trim(from: 0, to: 0.72)
                            .stroke(
                                style.success,
                                style: StrokeStyle(lineWidth: 16, lineCap: .round)
                            )
                            .rotationEffect(angle)
                        Text(timeline.date, style: .time)
                            .font(.title3.monospacedDigit())
                    }
                }
                .frame(width: 220, height: 220)
            }

            DemoCard(title: "Animation", subtitle: "State, transition, spring") {
                VStack(spacing: 18) {
                    Button(animate ? "Reset" : "Animate") {
                        withAnimation(.spring(response: 0.45, dampingFraction: 0.7)) {
                            animate.toggle()
                        }
                    }
                    HStack {
                        RoundedRectangle(cornerRadius: style.controlCornerRadius)
                            .fill(style.secondaryAccent.gradient)
                            .frame(width: animate ? 180 : 70, height: 70)
                        if animate {
                            Label("Inserted", systemImage: "sparkle")
                                .transition(.move(edge: .trailing).combined(with: .opacity))
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        }
    }
}

struct PresentationShowcase: View {
    @State private var showSheet = false
    @State private var showPopover = false
    @State private var showAlert = false
    @State private var showDialog = false

    var body: some View {
        DemoGrid {
            DemoCard(title: "Sheets and popovers", subtitle: "Secondary surfaces") {
                HStack {
                    Button("Show sheet") {
                        showSheet = true
                    }
                    Button("Show popover") {
                        showPopover = true
                    }
                    .popover(isPresented: $showPopover, arrowEdge: .bottom) {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Popover content", systemImage: "bubble.left.and.bubble.right")
                                .font(.headline)
                            Text("Use popovers for contextual controls and compact previews.")
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .frame(width: 260)
                    }
                }
                .sheet(isPresented: $showSheet) {
                    SheetExampleView()
                }
            }

            DemoCard(title: "Alerts", subtitle: "Alert and confirmation dialog") {
                HStack {
                    Button("Show alert") {
                        showAlert = true
                    }
                    Button("Confirm action") {
                        showDialog = true
                    }
                }
                .alert("Demo alert", isPresented: $showAlert) {
                    Button("OK") {}
                } message: {
                    Text("Alerts should be direct and rare.")
                }
                .confirmationDialog("Choose an action", isPresented: $showDialog) {
                    Button("Duplicate") {}
                    Button("Archive") {}
                    Button("Delete", role: .destructive) {}
                }
            }

            DemoCard(title: "Toolbar pattern", subtitle: "Place commands near context") {
                VStack(alignment: .leading, spacing: 12) {
                    Text("This window also includes a sidebar command and home toolbar item.")
                        .foregroundStyle(.secondary)
                    HStack {
                        Button { } label: { Label("New", systemImage: "plus") }
                        Button { } label: { Label("Filter", systemImage: "line.3.horizontal.decrease.circle") }
                        Button { } label: { Label("More", systemImage: "ellipsis.circle") }
                    }
                }
            }
        }
    }
}

struct SheetExampleView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Label("Sheet example", systemImage: "rectangle.on.rectangle")
                .font(.title.bold())
            Text("Sheets work well for focused tasks that need room without taking over the whole app.")
                .foregroundStyle(.secondary)
            HStack {
                Spacer()
                Button("Close") {
                    dismiss()
                }
                .keyboardShortcut(.defaultAction)
            }
        }
        .padding(28)
        .frame(width: 420)
    }
}

struct DemoGrid<Content: View>: View {
    @ViewBuilder var content: Content
    @Environment(\.galleryStyle) private var style

    var body: some View {
        LazyVGrid(
            columns: [
                GridItem(
                    .adaptive(minimum: 360),
                    spacing: style.spacing,
                    alignment: .top
                )
            ],
            alignment: .leading,
            spacing: style.spacing
        ) {
            content
        }
    }
}

struct Pill: View {
    let text: String
    let color: Color

    init(_ text: String, _ color: Color) {
        self.text = text
        self.color = color
    }

    var body: some View {
        Text(text)
            .font(.callout.bold())
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(color.opacity(0.16), in: Capsule())
            .foregroundStyle(color)
    }
}

struct Person: Identifiable {
    let id = UUID()
    let name: String
    let role: String
    let score: Int
    let symbol: String

    static let samples = [
        Person(name: "Avery", role: "Design", score: 92, symbol: "paintpalette"),
        Person(name: "Blake", role: "iOS", score: 87, symbol: "iphone"),
        Person(name: "Casey", role: "Backend", score: 76, symbol: "server.rack"),
        Person(name: "Devon", role: "QA", score: 81, symbol: "checklist")
    ]
}

struct Topic: Identifiable {
    let id = UUID()
    let title: String
    let symbol: String
    var children: [Topic]? = nil

    static let samples = [
        Topic(title: "Navigation", symbol: "sidebar.left", children: [
            Topic(title: "NavigationSplitView", symbol: "rectangle.split.3x1"),
            Topic(title: "NavigationStack", symbol: "square.stack.3d.up")
        ]),
        Topic(title: "Controls", symbol: "switch.2", children: [
            Topic(title: "Buttons", symbol: "button.programmable"),
            Topic(title: "Pickers", symbol: "filemenu.and.selection")
        ]),
        Topic(title: "Surfaces", symbol: "rectangle.on.rectangle", children: [
            Topic(title: "Sheets", symbol: "rectangle.portrait.bottomhalf.inset.filled"),
            Topic(title: "Popovers", symbol: "bubble")
        ])
    ]
}
