import SwiftUI

struct ThemePicker: View {
    @Binding var selection: String

    private var theme: GalleryTheme {
        GalleryTheme(rawValue: selection) ?? .aurora
    }

    var body: some View {
        Menu {
            Picker("Theme", selection: $selection) {
                ForEach(GalleryTheme.allCases) { theme in
                    Label(theme.definition.name, systemImage: theme.definition.symbol)
                        .tag(theme.rawValue)
                }
            }
        } label: {
            Label(theme.definition.name, systemImage: "paintpalette")
        }
        .help("Switch the component gallery style")
        .accessibilityLabel("Current theme: \(theme.definition.name)")
    }
}

struct ThemeStylesShowcase: View {
    @Binding var selectedThemeID: String
    @Environment(\.galleryStyle) private var style
    @State private var customToggle = true
    @State private var notifications = false
    @State private var density = "Comfortable"
    @State private var progress = 0.72

    private var selectedTheme: GalleryTheme {
        GalleryTheme(rawValue: selectedThemeID) ?? .aurora
    }

    var body: some View {
        VStack(alignment: .leading, spacing: style.spacing) {
            DemoCard(
                title: "Style definitions",
                subtitle: "Each preset supplies semantic colors, shape, spacing, type, and elevation tokens"
            ) {
                LazyVGrid(
                    columns: [GridItem(.adaptive(minimum: 210), spacing: 14)],
                    spacing: 14
                ) {
                    ForEach(GalleryTheme.allCases) { theme in
                        ThemePreviewCard(
                            theme: theme,
                            isSelected: selectedTheme == theme
                        ) {
                            selectedThemeID = theme.rawValue
                        }
                    }
                }
            }

            DemoGrid {
                DemoCard(
                    title: "Custom button styles",
                    subtitle: "One ButtonStyle implementation, rendered from the active tokens"
                ) {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Button("Primary action") {}
                                .buttonStyle(GalleryPrimaryButtonStyle())
                            Button("Secondary") {}
                                .buttonStyle(GallerySecondaryButtonStyle())
                        }
                        Button {
                        } label: {
                            Label("Continue with \(style.name)", systemImage: "arrow.right")
                        }
                        .buttonStyle(GalleryPrimaryButtonStyle())
                    }
                }

                DemoCard(
                    title: "Custom toggle & native tint",
                    subtitle: "Custom controls and standard SwiftUI controls share the same accent"
                ) {
                    VStack(alignment: .leading, spacing: 16) {
                        Toggle("Automatic styling", isOn: $customToggle)
                            .toggleStyle(GallerySwitchToggleStyle())
                        Toggle("Product notifications", isOn: $notifications)
                        Picker("Density", selection: $density) {
                            Text("Compact").tag("Compact")
                            Text("Comfortable").tag("Comfortable")
                            Text("Spacious").tag("Spacious")
                        }
                        .pickerStyle(.segmented)
                    }
                }

                DemoCard(
                    title: "Progress & status styles",
                    subtitle: "Semantic styles stay readable across every palette"
                ) {
                    VStack(alignment: .leading, spacing: 18) {
                        ProgressView("Preparing components", value: progress)
                            .progressViewStyle(GalleryProgressStyle())
                        Slider(value: $progress)
                        HStack {
                            Label("Active", systemImage: "checkmark.circle.fill")
                                .labelStyle(GalleryStatusLabelStyle())
                            Label("Synced", systemImage: "arrow.triangle.2.circlepath")
                                .labelStyle(GalleryStatusLabelStyle())
                        }
                    }
                }

                DemoCard(
                    title: "Active design tokens",
                    subtitle: "Components consume semantic values instead of hard-coded styling"
                ) {
                    VStack(alignment: .leading, spacing: 14) {
                        HStack(spacing: 10) {
                            ForEach(Array(style.palette.enumerated()), id: \.offset) { index, color in
                                color
                                    .frame(width: 42, height: 42)
                                    .clipShape(
                                        RoundedRectangle(cornerRadius: style.controlCornerRadius)
                                    )
                                    .overlay {
                                        RoundedRectangle(cornerRadius: style.controlCornerRadius)
                                            .stroke(.white.opacity(0.35))
                                    }
                                    .accessibilityLabel("Palette color \(index + 1)")
                            }
                        }
                        Grid(alignment: .leading, horizontalSpacing: 18, verticalSpacing: 8) {
                            tokenRow("Theme", style.name)
                            tokenRow("Card radius", "\(Int(style.cornerRadius)) pt")
                            tokenRow("Control radius", "\(Int(style.controlCornerRadius)) pt")
                            tokenRow("Base spacing", "\(Int(style.spacing)) pt")
                            tokenRow("Font design", fontDesignName)
                            tokenRow("Surface", surfaceTreatmentName)
                        }
                    }
                }
            }

            DemoCard(
                title: "Environment-driven styling",
                subtitle: "Descendants update immediately when a different definition is installed"
            ) {
                Text(
                    """
                    GalleryRootView()
                        .environment(\\.galleryStyle, theme.definition)
                        .tint(theme.definition.accent)
                    """
                )
                .font(.system(.body, design: .monospaced))
                .textSelection(.enabled)
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    style.accent.opacity(0.08),
                    in: RoundedRectangle(cornerRadius: style.controlCornerRadius)
                )
            }
        }
    }

    @ViewBuilder
    private func tokenRow(_ name: String, _ value: String) -> some View {
        GridRow {
            Text(name)
                .foregroundStyle(.secondary)
            Text(value)
                .fontWeight(.medium)
        }
    }

    private var fontDesignName: String {
        switch style.fontDesign {
        case .default: "Default"
        case .rounded: "Rounded"
        case .serif: "Serif"
        case .monospaced: "Monospaced"
        @unknown default: "Custom"
        }
    }

    private var surfaceTreatmentName: String {
        switch style.surfaceTreatment {
        case .soft: "Soft"
        case .crisp: "Crisp"
        case .tactile: "Tactile"
        }
    }
}

private struct ThemePreviewCard: View {
    let theme: GalleryTheme
    let isSelected: Bool
    let onSelect: () -> Void

    private var style: GalleryStyleDefinition {
        theme.definition
    }

    var body: some View {
        Button(action: onSelect) {
            VStack(alignment: .leading, spacing: 13) {
                HStack {
                    Image(systemName: style.symbol)
                        .font(.title2)
                        .foregroundStyle(style.accent)
                    Spacer()
                    Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(isSelected ? style.accent : .secondary)
                }

                VStack(alignment: .leading, spacing: 3) {
                    Text(style.name)
                        .font(.headline)
                    Text(style.summary)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.leading)
                }

                HStack(spacing: 6) {
                    ForEach(Array(style.palette.enumerated()), id: \.offset) { _, color in
                        color
                            .frame(height: 7)
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(15)
            .frame(maxWidth: .infinity, minHeight: 142, alignment: .leading)
            .background(
                style.surfaceTint.opacity(
                    isSelected
                        ? max(style.surfaceTintOpacity, 0.13)
                        : max(style.surfaceTintOpacity * 0.7, 0.055)
                ),
                in: RoundedRectangle(cornerRadius: style.cornerRadius)
            )
            .overlay {
                RoundedRectangle(cornerRadius: style.cornerRadius)
                    .stroke(
                        isSelected
                            ? style.accent
                            : style.surfaceBorder.opacity(style.surfaceBorderOpacity),
                        lineWidth: isSelected ? 2 : 1
                    )
                RoundedRectangle(cornerRadius: style.cornerRadius)
                    .inset(by: isSelected ? 2 : 1)
                    .stroke(style.bevelGradient)
            }
            .contentShape(RoundedRectangle(cornerRadius: style.cornerRadius))
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(style.name) theme")
        .accessibilityValue(isSelected ? "Selected" : "Not selected")
    }
}
