import SwiftUI
import Charts

struct ProgressDataShowcase: View {
    @State private var progress = 0.68
    private let bars: [Double] = [0.32, 0.74, 0.51, 0.9, 0.63, 0.45, 0.82]
    private let weekly = ChartPoint.weekly

    var body: some View {
        DemoGrid {
            DemoCard(title: "ProgressView", subtitle: "线性、环形、不确定进度") {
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

            DemoCard(title: "Gauge", subtitle: "容量与配件样式") {
                HStack(spacing: 28) {
                    Gauge(value: progress) { Text("CPU") }
                        .gaugeStyle(.accessoryCircularCapacity)
                    Gauge(value: progress) { Text("磁盘") }
                        .gaugeStyle(.accessoryLinearCapacity)
                    Gauge(value: progress, in: 0...1) {
                        Text("负载")
                    } currentValueLabel: {
                        Text(progress, format: .percent)
                    }
                    .gaugeStyle(.linearCapacity)
                }
            }

            DemoCard(title: "Swift Charts · Bar", subtitle: "系统 Charts 框架柱状图") {
                Chart(weekly) { point in
                    BarMark(
                        x: .value("日", point.label),
                        y: .value("值", point.value)
                    )
                    .foregroundStyle(by: .value("日", point.label))
                }
                .chartLegend(.hidden)
                .frame(height: 200)
            }

            DemoCard(title: "Swift Charts · Line", subtitle: "折线图与区域填充") {
                Chart(weekly) { point in
                    LineMark(
                        x: .value("日", point.label),
                        y: .value("值", point.value)
                    )
                    .interpolationMethod(.catmullRom)
                    AreaMark(
                        x: .value("日", point.label),
                        y: .value("值", point.value)
                    )
                    .foregroundStyle(.blue.opacity(0.2))
                    PointMark(
                        x: .value("日", point.label),
                        y: .value("值", point.value)
                    )
                }
                .frame(height: 200)
            }

            DemoCard(title: "Shape 柱状图", subtitle: "无依赖的轻量可视化") {
                HStack(alignment: .bottom, spacing: 10) {
                    ForEach(Array(bars.enumerated()), id: \.offset) { index, value in
                        VStack {
                            RoundedRectangle(cornerRadius: 5)
                                .fill(index == 3 ? .orange : .blue)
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
    @State private var phase = 0.0

    var body: some View {
        DemoGrid {
            DemoCard(title: "Canvas", subtitle: "即时模式绑图") {
                Canvas { context, size in
                    let rect = CGRect(origin: .zero, size: size).insetBy(dx: 12, dy: 12)
                    context.stroke(Path(roundedRect: rect, cornerRadius: 16), with: .color(.blue), lineWidth: 3)
                    for index in 0..<8 {
                        let fraction = Double(index) / 8
                        let x = rect.minX + rect.width * fraction
                        let y = rect.midY + sin(fraction * .pi * 2) * 42
                        let dot = CGRect(x: x, y: y, width: 18, height: 18)
                        context.fill(Path(ellipseIn: dot), with: .color(.orange))
                    }
                }
                .frame(height: 220)
            }

            DemoCard(title: "TimelineView", subtitle: "时间驱动渲染") {
                TimelineView(.animation) { timeline in
                    let seconds = timeline.date.timeIntervalSinceReferenceDate
                    let angle = Angle.degrees(seconds.truncatingRemainder(dividingBy: 6) / 6 * 360)
                    ZStack {
                        Circle().stroke(.quaternary, lineWidth: 16)
                        Circle()
                            .trim(from: 0, to: 0.72)
                            .stroke(.green, style: StrokeStyle(lineWidth: 16, lineCap: .round))
                            .rotationEffect(angle)
                        Text(timeline.date, style: .time)
                            .font(.title3.monospacedDigit())
                    }
                }
                .frame(width: 220, height: 220)
            }

            DemoCard(title: "Animation", subtitle: "Spring、Transition") {
                VStack(spacing: 18) {
                    Button(animate ? "重置" : "播放动画") {
                        withAnimation(.spring(response: 0.45, dampingFraction: 0.7)) {
                            animate.toggle()
                        }
                    }
                    HStack {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(.pink.gradient)
                            .frame(width: animate ? 180 : 70, height: 70)
                        if animate {
                            Label("插入", systemImage: "sparkle")
                                .transition(.move(edge: .trailing).combined(with: .opacity))
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }

            DemoCard(title: "PhaseAnimator", subtitle: "多阶段相位动画") {
                PhaseAnimator([0.0, 1.0, 0.5, 1.0], trigger: phase) { phaseValue in
                    RoundedRectangle(cornerRadius: 12)
                        .fill(.indigo.gradient)
                        .frame(width: 80 + phaseValue * 100, height: 60)
                        .rotationEffect(.degrees(phaseValue * 15))
                } animation: { _ in
                    .easeInOut(duration: 0.8)
                }
                Button("触发 Phase") { phase += 1 }
            }

            DemoCard(title: "Shapes", subtitle: "Circle、Capsule、Path") {
                HStack(spacing: 20) {
                    Circle().fill(.red).frame(width: 50, height: 50)
                    Capsule().fill(.green.gradient).frame(width: 80, height: 40)
                    RoundedRectangle(cornerRadius: 8).stroke(.blue, lineWidth: 3).frame(width: 60, height: 60)
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: 30))
                        path.addLine(to: CGPoint(x: 30, y: 0))
                        path.addLine(to: CGPoint(x: 60, y: 30))
                        path.closeSubpath()
                    }
                    .fill(.orange)
                    .frame(width: 60, height: 30)
                }
            }
        }
    }
}
