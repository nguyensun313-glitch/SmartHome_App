import SwiftUI

// 5.11 — Vòng tròn khí hậu 22.4°C với handle hồng trên vành
struct ClimateView: View {
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var temperature = 22.4
    @State private var isHeating = false
    // Các quick-action đang bật (mapping index -> đèn/nhạc/lạnh/điện)
    @State private var activeQuick: Set<Int> = [2] // mặc định bật chế độ lạnh
    @State private var showAdjustSheet = false

    private let minTemp = 16.0
    private let maxTemp = 30.0
    // Cung tròn: bắt đầu 135°, quét 270° (hở phía dưới)
    private let startAngle = 135.0
    private let sweep = 270.0

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 28) {
                ScreenHeader(title: lang.strings.airConditioner, onBack: { onBack(); dismiss() })

                // 4 nút tròn quick-action: bấm bật/tắt, nút đang bật tô hồng
                HStack(spacing: 18) {
                    ForEach(Array(["lightbulb", "music.note", "snowflake", "bolt.fill"].enumerated()),
                            id: \.offset) { i, icon in
                        Button {
                            // mapping state: có trong set = đang bật
                            if activeQuick.contains(i) { activeQuick.remove(i) } else { activeQuick.insert(i) }
                        } label: {
                            Image(systemName: icon)
                                .font(.system(size: 17))
                                .foregroundColor(.white)
                                .frame(width: 50, height: 50)
                                .background(Circle().fill(activeQuick.contains(i)
                                    ? AppColors.pinkAccent : .white.opacity(0.1)))
                                .overlay(Circle().stroke(activeQuick.contains(i)
                                    ? AppColors.pinkAccent : .white.opacity(0.4), lineWidth: 1))
                        }
                        .accessibilityIdentifier("quickAction\(i)")
                    }
                }

                // Vòng tròn lớn: arc viền trắng mảnh + chấm hồng (handle) KÉO ĐƯỢC quanh vành
                ZStack {
                    Canvas { ctx, size in
                        let center = CGPoint(x: size.width / 2, y: size.height / 2)
                        let radius = min(size.width, size.height) / 2 - 12

                        // Vẽ cung tròn nền: từ startAngle quét sweep độ
                        var arc = Path()
                        arc.addArc(center: center, radius: radius,
                                   startAngle: .degrees(startAngle),
                                   endAngle: .degrees(startAngle + sweep),
                                   clockwise: false)
                        ctx.stroke(arc, with: .color(.white.opacity(0.5)),
                                   style: StrokeStyle(lineWidth: 2, lineCap: .round))

                        // Handle theo góc: angle = startAngle + sweep * ratio
                        // điểm chấm = center + R * (cos(angle), sin(angle))
                        let ratio = (temperature - minTemp) / (maxTemp - minTemp)
                        let angle = (startAngle + sweep * ratio) * .pi / 180
                        let handleCenter = CGPoint(x: center.x + radius * cos(angle),
                                                   y: center.y + radius * sin(angle))
                        let handleRect = CGRect(x: handleCenter.x - 10, y: handleCenter.y - 10,
                                                width: 20, height: 20)
                        ctx.fill(Path(ellipseIn: handleRect), with: .color(AppColors.pinkAccent))
                    }
                    .frame(width: 260, height: 260)
                    .contentShape(Circle())
                    // Kéo chấm hồng để chỉnh nhiệt độ:
                    // 1) đổi điểm chạm -> góc bằng atan2(dy, dx)
                    // 2) chuẩn hóa góc về [0, 360) tính từ startAngle
                    // 3) nếu nằm trong cung sweep -> ratio = delta/sweep -> nhiệt độ
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onChanged { value in
                                let center = CGPoint(x: 130, y: 130) // tâm của frame 260x260
                                let dx = value.location.x - center.x
                                let dy = value.location.y - center.y
                                var deg = atan2(dy, dx) * 180 / .pi   // (-180, 180]
                                if deg < 0 { deg += 360 }             // [0, 360)
                                var delta = deg - startAngle
                                if delta < 0 { delta += 360 }         // độ lệch so với đầu cung
                                guard delta <= sweep else { return }  // chạm vào khoảng hở -> bỏ qua
                                let ratio = delta / sweep
                                // Làm tròn 1 chữ số thập phân như thiết kế (22.4°C)
                                temperature = ((minTemp + (maxTemp - minTemp) * ratio) * 10).rounded() / 10
                            }
                    )

                    Text(String(format: "%.1f°C", temperature))
                        .font(.system(size: 46, weight: .bold))
                        .foregroundColor(.white)
                }

                // Hàng "Sưởi ấm" chữ trắng trên nền tối + Toggle
                Toggle(isOn: $isHeating) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(lang.strings.heating)
                            .font(.system(size: 15, weight: .semibold))
                            .foregroundColor(.white)
                        Text("18°C")
                            .font(.system(size: 13))
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .tint(AppColors.pinkAccent)
                .padding(.horizontal, 4)

                SecondaryButton(title: lang.strings.adjustTemperature, action: { showAdjustSheet = true })
                    .padding(.bottom, 8)

                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
        // Bảng chỉnh nhiệt độ bằng slider, đồng bộ realtime với vòng tròn phía sau
        .sheet(isPresented: $showAdjustSheet) {
            VStack(spacing: 12) {
                Text(lang.strings.adjustTemperature)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(AppColors.indigoDeep)
                    .padding(.top, 24)
                Text(String(format: "%.1f°C", temperature))
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(AppColors.pinkAccent)
                Slider(value: $temperature, in: minTemp...maxTemp, step: 0.1)
                    .tint(AppColors.pinkAccent)
                HStack {
                    Text("16°C"); Spacer(); Text("30°C")
                }
                .font(.system(size: 12)).foregroundColor(AppColors.textGrey)
                Spacer()
            }
            .padding(.horizontal, 24)
            .presentationDetents([.height(220)])
        }
    }
}

#Preview {
    NavigationStack { ClimateView(onBack: {}) }
        .environment(LanguageManager())
}
