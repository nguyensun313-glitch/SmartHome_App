import SwiftUI

// Mặt số tròn vẽ bằng Canvas: các vạch tick tô sáng theo giá trị
struct CircularDial: View {
    let value: Int
    var minValue: Int = 10
    var maxValue: Int = 30
    var unit: String = "°"
    var caption: String? = nil // nhãn trên số; nil -> "Nhiệt độ phòng" theo ngôn ngữ
    var onIncrease: (() -> Void)? = nil
    var onDecrease: (() -> Void)? = nil

    private let tickCount = 40
    private let sweep: Double = 280   // độ cung quét
    private let startAngle: Double = 130

    // Đọc ngôn ngữ từ environment (optional để preview đứng riêng không crash)
    @Environment(LanguageManager.self) private var lang: LanguageManager?

    var body: some View {
        ZStack {
            Canvas { ctx, size in
                let radius = min(size.width, size.height) / 2
                let center = CGPoint(x: size.width / 2, y: size.height / 2)
                // tỉ lệ vạch "sáng" theo giá trị hiện tại
                let ratio = Double(max(0, min(value - minValue, maxValue - minValue)))
                          / Double(maxValue - minValue)
                for i in 0..<tickCount {
                    // góc của vạch thứ i: đi từ startAngle, quét đều hết cung sweep
                    let deg = startAngle + sweep * Double(i) / Double(tickCount - 1)
                    let rad = deg * .pi / 180
                    let cosA = cos(rad), sinA = sin(rad)
                    let outer = radius, inner = radius - 22
                    let active = Double(i) <= Double(tickCount - 1) * ratio
                    var p = Path()
                    p.move(to: CGPoint(x: center.x + inner * cosA, y: center.y + inner * sinA))
                    p.addLine(to: CGPoint(x: center.x + outer * cosA, y: center.y + outer * sinA))
                    ctx.stroke(p,
                        with: .color(active ? AppColors.pinkAccent : AppColors.pinkAccent.opacity(0.2)),
                        style: StrokeStyle(lineWidth: 5, lineCap: .round))
                }
            }
            VStack(spacing: 8) {
                Text(caption ?? lang?.strings.roomTemperature ?? "Nhiệt độ phòng")
                    .font(.system(size: 13)).foregroundColor(AppColors.textGrey)
                HStack(spacing: 16) {
                    if let onDecrease {
                        Button(action: onDecrease) { Image(systemName: "minus").foregroundColor(AppColors.pinkAccent) }
                            .accessibilityIdentifier("dialMinus")
                    }
                    Text("\(value)\(unit)").font(.system(size: 46, weight: .bold))
                        .foregroundColor(AppColors.indigoDeep)
                    if let onIncrease {
                        Button(action: onIncrease) { Image(systemName: "plus").foregroundColor(AppColors.pinkAccent) }
                            .accessibilityIdentifier("dialPlus")
                    }
                }
            }
        }
        .frame(width: 240, height: 240)
    }
}

#Preview {
    CircularDial(value: 27, onIncrease: {}, onDecrease: {})
        .padding()
        .background(Color.white)
}
