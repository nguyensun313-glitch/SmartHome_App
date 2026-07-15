import SwiftUI

// 5.8 — Mặt số tròn chỉnh nhiệt độ dùng CircularDial
struct ThermostatView: View {
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var temp = 27
    @State private var humidity = 45   // %
    @State private var lightLevel = 70 // %
    @State private var volume = 30     // %
    @State private var selectedTab = 0 // mapping state: 0 Nhiệt độ, 1 Độ ẩm, 2 Đèn, 3 Loa

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: lang.strings.livingRoom, onBack: { onBack(); dismiss() })

                // Hàng tab chữ, tab chọn có chấm hồng dưới chân
                HStack(spacing: 22) {
                    ForEach(lang.strings.thermostatTabs.indices, id: \.self) { i in
                        Button { selectedTab = i } label: {
                            VStack(spacing: 6) {
                                Text(lang.strings.thermostatTabs[i])
                                    .font(.system(size: 14, weight: selectedTab == i ? .bold : .regular))
                                    .foregroundColor(.white.opacity(selectedTab == i ? 1 : 0.6))
                                Circle()
                                    .fill(AppColors.pinkAccent)
                                    .frame(width: 5, height: 5)
                                    .opacity(selectedTab == i ? 1 : 0)
                            }
                        }
                    }
                    Spacer()
                }

                CardView {
                    VStack(spacing: 20) {
                        // Mỗi tab hiển thị một dial khác nhau (mapping selectedTab -> dial)
                        switch selectedTab {
                        case 0:
                            // Nhiệt độ: +/- 1, kẹp [10, 30]
                            CircularDial(
                                value: temp,
                                caption: lang.strings.roomTemperature,
                                onIncrease: { if temp < 30 { temp += 1 } },
                                onDecrease: { if temp > 10 { temp -= 1 } }
                            )
                        case 1:
                            // Độ ẩm: +/- 5%, kẹp [0, 100]
                            CircularDial(
                                value: humidity, minValue: 0, maxValue: 100, unit: "%",
                                caption: lang.strings.roomHumidity,
                                onIncrease: { humidity = min(100, humidity + 5) },
                                onDecrease: { humidity = max(0, humidity - 5) }
                            )
                        case 2:
                            // Độ sáng đèn: +/- 5%, kẹp [0, 100]
                            CircularDial(
                                value: lightLevel, minValue: 0, maxValue: 100, unit: "%",
                                caption: lang.strings.lightBrightness,
                                onIncrease: { lightLevel = min(100, lightLevel + 5) },
                                onDecrease: { lightLevel = max(0, lightLevel - 5) }
                            )
                        default:
                            // Âm lượng loa: +/- 5%, kẹp [0, 100]
                            CircularDial(
                                value: volume, minValue: 0, maxValue: 100, unit: "%",
                                caption: lang.strings.speakerVolume,
                                onIncrease: { volume = min(100, volume + 5) },
                                onDecrease: { volume = max(0, volume - 5) }
                            )
                        }

                        // 3 nút tròn: độ ẩm / nguồn (nổi bật hồng) / hẹn giờ
                        HStack(spacing: 24) {
                            roundButton(icon: "drop", highlighted: false)
                            roundButton(icon: "power", highlighted: true)
                            roundButton(icon: "clock", highlighted: false)
                        }
                    }
                }

                // 3 chấm phân trang
                HStack(spacing: 8) {
                    ForEach(0..<3, id: \.self) { i in
                        Circle()
                            .fill(i == 0 ? AppColors.pinkAccent : Color.white.opacity(0.4))
                            .frame(width: 7, height: 7)
                    }
                }

                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private func roundButton(icon: String, highlighted: Bool) -> some View {
        Button {} label: {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(highlighted ? .white : AppColors.textGrey)
                .frame(width: 52, height: 52)
                .background(
                    Circle().fill(highlighted ? AppColors.pinkAccent : Color.white)
                        .shadow(color: .black.opacity(0.08), radius: 6, y: 3)
                )
        }
    }
}

#Preview {
    NavigationStack { ThermostatView(onBack: {}) }
        .environment(LanguageManager())
}
