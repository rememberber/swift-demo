import SwiftUI

struct DemoCard<Content: View>: View {
    let title: String
    let subtitle: String
    @ViewBuilder var content: Content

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
        .padding(16)
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 10))
        .overlay {
            RoundedRectangle(cornerRadius: 10)
                .stroke(.quaternary)
        }
    }
}

struct DemoGrid<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        LazyVGrid(
            columns: [GridItem(.adaptive(minimum: 360), spacing: 18, alignment: .top)],
            alignment: .leading,
            spacing: 18
        ) {
            content
        }
    }
}

struct HeaderView: View {
    let section: GallerySection

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: section.symbol)
                .font(.system(size: 36, weight: .semibold))
                .symbolRenderingMode(.hierarchical)
                .foregroundStyle(.blue)
                .frame(width: 58, height: 58)
                .background(.blue.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 4) {
                Text(section.rawValue)
                    .font(.largeTitle.bold())
                Text(section.subtitle)
                    .foregroundStyle(.secondary)
            }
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

struct CodeSnippet: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.system(.caption, design: .monospaced))
            .padding(10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.quaternary.opacity(0.5), in: RoundedRectangle(cornerRadius: 6))
            .textSelection(.enabled)
    }
}

struct SheetExampleView: View {
    let title: String
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Label(title, systemImage: "rectangle.on.rectangle")
                .font(.title.bold())
            Text("Sheet 适合需要额外空间、但不完全接管整个窗口的聚焦任务。")
                .foregroundStyle(.secondary)
            HStack {
                Spacer()
                Button("关闭") { dismiss() }
                    .keyboardShortcut(.defaultAction)
            }
        }
        .padding(28)
        .frame(width: 420)
    }
}

struct YellowGlowButtonStyle: ButtonStyle {
    var glowScale: CGFloat = 1

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline.bold())
            .padding(.horizontal, 22)
            .padding(.vertical, 11)
            .foregroundStyle(.black.opacity(0.85))
            .background {
                Capsule()
                    .fill(
                        LinearGradient(
                            colors: [.yellow, Color(red: 1, green: 0.82, blue: 0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            .overlay {
                Capsule()
                    .stroke(.yellow.opacity(0.9), lineWidth: 1)
            }
            .shadow(color: .yellow.opacity(0.75), radius: 10 * glowScale)
            .shadow(color: .yellow.opacity(0.55), radius: 16 * glowScale)
            .shadow(color: .orange.opacity(0.35), radius: 22 * glowScale)
            .scaleEffect(configuration.isPressed ? 0.96 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

struct YellowGlowButton: View {
    let title: String
    var pulsing = false
    let action: () -> Void

    @State private var glowExpanded = false

    private var glowScale: CGFloat {
        pulsing && glowExpanded ? 1.65 : 1
    }

    var body: some View {
        Button(title, action: action)
            .buttonStyle(YellowGlowButtonStyle(glowScale: glowScale))
            .onAppear {
                guard pulsing else { return }
                withAnimation(.easeInOut(duration: 1.4).repeatForever(autoreverses: true)) {
                    glowExpanded = true
                }
            }
    }
}
