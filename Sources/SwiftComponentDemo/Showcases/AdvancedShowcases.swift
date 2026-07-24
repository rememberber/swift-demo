import SwiftUI

struct ModifiersShowcase: View {
    @State private var rotation = 0.0
    @State private var scale = 1.0

    var body: some View {
        DemoGrid {
            DemoCard(title: "Transform", subtitle: "rotationEffect、scaleEffect、offset") {
                VStack(spacing: 16) {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.blue.gradient)
                        .frame(width: 80, height: 80)
                        .rotationEffect(.degrees(rotation))
                        .scaleEffect(scale)
                    HStack {
                        Slider(value: $rotation, in: 0...360) { Text("旋转") }
                        Slider(value: $scale, in: 0.5...1.5) { Text("缩放") }
                    }
                }
            }

            DemoCard(title: "Clip 与 Mask", subtitle: "clipShape、mask、compositingGroup") {
                HStack(spacing: 24) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 48))
                        .foregroundStyle(.yellow)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(.orange, lineWidth: 2))
                    LinearGradient(colors: [.purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                        .frame(width: 80, height: 80)
                        .mask {
                            Image(systemName: "heart.fill")
                                .font(.system(size: 64))
                        }
                }
            }

            DemoCard(title: "GeometryReader", subtitle: "读取父级尺寸") {
                GeometryReader { proxy in
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.teal.opacity(0.2))
                        VStack(spacing: 4) {
                            Text("宽: \(Int(proxy.size.width))")
                            Text("高: \(Int(proxy.size.height))")
                        }
                        .font(.caption.monospacedDigit())
                    }
                }
                .frame(height: 100)
            }

            DemoCard(title: "Environment", subtitle: "environment、environmentObject") {
                VStack(alignment: .leading, spacing: 12) {
                    Text("默认字体")
                    Text("自定义环境字体")
                        .environment(\.font, .title2.bold())
                    HStack {
                        Circle().frame(width: 20, height: 20)
                        Text("colorScheme: light/dark 由系统决定")
                    }
                    .environment(\.colorScheme, .light)
                }
            }

            DemoCard(title: "Layout 修饰符", subtitle: "padding、frame、background、overlay") {
                Text("Overlay 示例")
                    .padding()
                    .background(.blue.opacity(0.15), in: RoundedRectangle(cornerRadius: 8))
                    .overlay(alignment: .topTrailing) {
                        Image(systemName: "pin.fill")
                            .font(.caption)
                            .padding(4)
                            .background(.orange, in: Circle())
                            .offset(x: 6, y: -6)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            DemoCard(title: "Redacted", subtitle: "占位骨架屏") {
                VStack(alignment: .leading, spacing: 8) {
                    Text("真实内容标题").font(.headline)
                    Text("这是一段会被 redacted 的副标题文字")
                        .redacted(reason: .placeholder)
                }
            }
        }
    }
}

struct MaterialsShowcase: View {
    var body: some View {
        DemoGrid {
            DemoCard(title: "Material", subtitle: "ultraThin 到 thick 材质") {
                ZStack {
                    LinearGradient(colors: [.blue, .purple, .pink], startPoint: .topLeading, endPoint: .bottomTrailing)
                        .frame(height: 160)
                    HStack(spacing: 12) {
                        materialTile("Ultra", .ultraThinMaterial)
                        materialTile("Thin", .thinMaterial)
                        materialTile("Regular", .regularMaterial)
                        materialTile("Thick", .thickMaterial)
                    }
                    .padding()
                }
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }

            DemoCard(title: "Gradient", subtitle: "Linear、Radial、Angular") {
                HStack(spacing: 16) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(LinearGradient(colors: [.cyan, .blue], startPoint: .top, endPoint: .bottom))
                        .frame(height: 80)
                    RoundedRectangle(cornerRadius: 8)
                        .fill(RadialGradient(colors: [.yellow, .orange, .red], center: .center, startRadius: 0, endRadius: 60))
                        .frame(height: 80)
                    RoundedRectangle(cornerRadius: 8)
                        .fill(AngularGradient(colors: [.red, .yellow, .green, .blue, .red], center: .center))
                        .frame(height: 80)
                }
            }

            DemoCard(title: "Shadow 与 Border", subtitle: "阴影、描边、圆角") {
                HStack(spacing: 24) {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.white)
                        .frame(width: 80, height: 80)
                        .shadow(color: .black.opacity(0.2), radius: 8, y: 4)
                    RoundedRectangle(cornerRadius: 12)
                        .strokeBorder(.blue, lineWidth: 3)
                        .frame(width: 80, height: 80)
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.green.opacity(0.2))
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(.green, style: StrokeStyle(lineWidth: 2, dash: [6, 4])))
                        .frame(width: 80, height: 80)
                }
            }

            DemoCard(title: "foregroundStyle", subtitle: "hierarchical、gradient 前景") {
                VStack(alignment: .leading, spacing: 10) {
                    Text("Primary").foregroundStyle(.primary)
                    Text("Secondary").foregroundStyle(.secondary)
                    Text("Tertiary").foregroundStyle(.tertiary)
                    Text("Gradient Text")
                        .font(.title2.bold())
                        .foregroundStyle(LinearGradient(colors: [.orange, .pink], startPoint: .leading, endPoint: .trailing))
                }
            }
        }
    }

    private func materialTile(_ label: String, _ material: Material) -> some View {
        VStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(material)
                .frame(width: 70, height: 70)
            Text(label).font(.caption2)
        }
    }
}

struct GesturesShowcase: View {
    @State private var tapCount = 0
    @State private var dragOffset = CGSize.zero
    @State private var magnification: CGFloat = 1.0
    @State private var longPressActive = false

    var body: some View {
        DemoGrid {
            DemoCard(title: "TapGesture", subtitle: "单击与双击") {
                VStack(spacing: 12) {
                    Text("点击次数: \(tapCount)")
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.blue.opacity(0.2))
                        .frame(height: 80)
                        .overlay(Text("点我").bold())
                        .onTapGesture(count: 2) { tapCount += 2 }
                        .onTapGesture { tapCount += 1 }
                }
            }

            DemoCard(title: "DragGesture", subtitle: "拖拽偏移") {
                ZStack {
                    RoundedRectangle(cornerRadius: 10).fill(.quaternary.opacity(0.5))
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.orange.gradient)
                        .frame(width: 80, height: 80)
                        .offset(dragOffset)
                        .gesture(
                            DragGesture()
                                .onChanged { dragOffset = $0.translation }
                                .onEnded { _ in
                                    withAnimation(.spring) { dragOffset = .zero }
                                }
                        )
                }
                .frame(height: 160)
            }

            DemoCard(title: "MagnificationGesture", subtitle: "捏合缩放") {
                VStack {
                    Image(systemName: "photo.artframe")
                        .font(.system(size: 48 * magnification))
                        .foregroundStyle(.purple)
                        .gesture(
                            MagnificationGesture()
                                .onChanged { magnification = max(0.5, min(2.5, $0)) }
                        )
                    Text("缩放: \(magnification, format: .number.precision(.fractionLength(2)))")
                        .font(.caption)
                }
            }

            DemoCard(title: "LongPressGesture", subtitle: "长按反馈") {
                RoundedRectangle(cornerRadius: 10)
                    .fill(longPressActive ? .green : .gray.opacity(0.3))
                    .frame(height: 80)
                    .overlay(Text(longPressActive ? "已长按" : "长按 1 秒").bold())
                    .onLongPressGesture(minimumDuration: 1) {
                        longPressActive = true
                    } onPressingChanged: { pressing in
                        if !pressing { longPressActive = false }
                    }
            }
        }
    }
}
