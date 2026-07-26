import SwiftUI

/// Semantic design tokens consumed by the gallery and its custom component styles.
///
/// Components depend on this value through `EnvironmentValues.galleryStyle`, so a
/// new visual language can be introduced without changing every component.
struct GalleryStyleDefinition {
    let name: String
    let summary: String
    let symbol: String
    let accent: Color
    let secondaryAccent: Color
    let success: Color
    let warning: Color
    let danger: Color
    let cornerRadius: CGFloat
    let controlCornerRadius: CGFloat
    let spacing: CGFloat
    let fontDesign: Font.Design
    let shadowRadius: CGFloat
    let backgroundTintOpacity: Double

    var palette: [Color] {
        [accent, secondaryAccent, success, warning]
    }
}

/// Built-in style definitions. Add another case and definition to introduce a
/// new theme; the picker and showcase discover it through `CaseIterable`.
enum GalleryTheme: String, CaseIterable, Identifiable {
    case aurora
    case ocean
    case sunset
    case forest

    var id: String { rawValue }

    var definition: GalleryStyleDefinition {
        switch self {
        case .aurora:
            GalleryStyleDefinition(
                name: "Aurora",
                summary: "Expressive indigo with soft, rounded surfaces",
                symbol: "sparkles",
                accent: .indigo,
                secondaryAccent: .cyan,
                success: .green,
                warning: .orange,
                danger: .red,
                cornerRadius: 18,
                controlCornerRadius: 11,
                spacing: 18,
                fontDesign: .rounded,
                shadowRadius: 14,
                backgroundTintOpacity: 0.065
            )
        case .ocean:
            GalleryStyleDefinition(
                name: "Ocean",
                summary: "Calm blue and teal for focused desktop tools",
                symbol: "water.waves",
                accent: .blue,
                secondaryAccent: .teal,
                success: .mint,
                warning: .orange,
                danger: .red,
                cornerRadius: 12,
                controlCornerRadius: 8,
                spacing: 16,
                fontDesign: .default,
                shadowRadius: 9,
                backgroundTintOpacity: 0.045
            )
        case .sunset:
            GalleryStyleDefinition(
                name: "Sunset",
                summary: "Warm orange and pink with generous curves",
                symbol: "sun.horizon.fill",
                accent: .orange,
                secondaryAccent: .pink,
                success: .green,
                warning: .yellow,
                danger: .red,
                cornerRadius: 24,
                controlCornerRadius: 14,
                spacing: 20,
                fontDesign: .rounded,
                shadowRadius: 18,
                backgroundTintOpacity: 0.07
            )
        case .forest:
            GalleryStyleDefinition(
                name: "Forest",
                summary: "Grounded green with compact, practical spacing",
                symbol: "leaf.fill",
                accent: .green,
                secondaryAccent: .mint,
                success: .teal,
                warning: .orange,
                danger: .red,
                cornerRadius: 8,
                controlCornerRadius: 6,
                spacing: 12,
                fontDesign: .serif,
                shadowRadius: 6,
                backgroundTintOpacity: 0.05
            )
        }
    }
}

private struct GalleryStyleEnvironmentKey: EnvironmentKey {
    static let defaultValue = GalleryTheme.aurora.definition
}

extension EnvironmentValues {
    var galleryStyle: GalleryStyleDefinition {
        get { self[GalleryStyleEnvironmentKey.self] }
        set { self[GalleryStyleEnvironmentKey.self] = newValue }
    }
}

extension View {
    /// Installs a complete style definition for every component below this view.
    func galleryTheme(_ theme: GalleryTheme) -> some View {
        let style = theme.definition
        return environment(\.galleryStyle, style)
            .tint(style.accent)
            .font(.system(.body, design: style.fontDesign))
    }
}

struct GalleryPrimaryButtonStyle: ButtonStyle {
    @Environment(\.galleryStyle) private var style

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.semibold))
            .foregroundStyle(.white)
            .padding(.horizontal, 15)
            .padding(.vertical, 9)
            .background(
                style.accent.gradient,
                in: RoundedRectangle(cornerRadius: style.controlCornerRadius)
            )
            .shadow(
                color: style.accent.opacity(configuration.isPressed ? 0.08 : 0.22),
                radius: configuration.isPressed ? 2 : 7,
                y: configuration.isPressed ? 1 : 4
            )
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.easeOut(duration: 0.14), value: configuration.isPressed)
    }
}

struct GallerySecondaryButtonStyle: ButtonStyle {
    @Environment(\.galleryStyle) private var style

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.body.weight(.medium))
            .foregroundStyle(style.accent)
            .padding(.horizontal, 15)
            .padding(.vertical, 9)
            .background(
                style.accent.opacity(configuration.isPressed ? 0.18 : 0.1),
                in: RoundedRectangle(cornerRadius: style.controlCornerRadius)
            )
            .overlay {
                RoundedRectangle(cornerRadius: style.controlCornerRadius)
                    .stroke(style.accent.opacity(0.28))
            }
            .scaleEffect(configuration.isPressed ? 0.98 : 1)
    }
}

struct GallerySwitchToggleStyle: ToggleStyle {
    @Environment(\.galleryStyle) private var style

    func makeBody(configuration: Configuration) -> some View {
        Button {
            withAnimation(.spring(response: 0.28, dampingFraction: 0.78)) {
                configuration.isOn.toggle()
            }
        } label: {
            HStack(spacing: 12) {
                configuration.label
                Spacer(minLength: 12)
                Capsule()
                    .fill(configuration.isOn ? style.accent : Color.secondary.opacity(0.22))
                    .frame(width: 46, height: 26)
                    .overlay(alignment: configuration.isOn ? .trailing : .leading) {
                        Circle()
                            .fill(.white)
                            .padding(3)
                            .shadow(color: .black.opacity(0.16), radius: 2, y: 1)
                    }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityValue(configuration.isOn ? "On" : "Off")
    }
}

struct GalleryProgressStyle: ProgressViewStyle {
    @Environment(\.galleryStyle) private var style

    func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 7) {
            if let label = configuration.label {
                label
                    .font(.caption.weight(.medium))
            }
            GeometryReader { proxy in
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(style.accent.opacity(0.12))
                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [style.accent, style.secondaryAccent],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(
                            width: proxy.size.width
                                * min(max(configuration.fractionCompleted ?? 0, 0), 1)
                        )
                }
            }
            .frame(height: 9)
        }
    }
}

struct GalleryStatusLabelStyle: LabelStyle {
    @Environment(\.galleryStyle) private var style

    func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: 7) {
            configuration.icon
            configuration.title
        }
        .font(.callout.weight(.semibold))
        .foregroundStyle(style.accent)
        .padding(.horizontal, 11)
        .padding(.vertical, 7)
        .background(style.accent.opacity(0.1), in: Capsule())
    }
}
