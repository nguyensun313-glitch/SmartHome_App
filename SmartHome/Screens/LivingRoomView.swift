import SwiftUI

// 5.7 — Điều khiển tổng hợp phòng khách: toggle thiết bị + slider nhiệt độ
struct LivingRoomView: View {
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var lamp = true
    @State private var airConditioner = false
    @State private var speaker = false
    @State private var temperature = 22.0 // °C, kéo slider đổi thật

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 20) {
                // onBack từ ngoài + dismiss để pop NavigationStack
                ScreenHeader(title: lang.strings.livingRoom, onBack: { onBack(); dismiss() })

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        DeviceToggleCard(name: lang.strings.ceilingLight, systemImage: "lightbulb", isOn: $lamp)

                        HStack(spacing: 16) {
                            DeviceToggleCard(name: lang.strings.airConditioner, systemImage: "snowflake", isOn: $airConditioner)
                            DeviceToggleCard(name: lang.strings.speaker, systemImage: "music.note", isOn: $speaker)
                        }

                        CardView {
                            VStack(alignment: .leading, spacing: 14) {
                                Text(lang.strings.temperature)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(AppColors.indigoDeep)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                // Dải mốc nhiệt độ
                                HStack {
                                    ForEach([14, 18, 22, 26, 30], id: \.self) { t in
                                        Text("\(t)°")
                                            .font(.system(size: 12))
                                            .foregroundColor(AppColors.textGrey)
                                        if t != 30 { Spacer() }
                                    }
                                }
                                Slider(value: $temperature, in: 14...30)
                                    .tint(AppColors.pinkAccent)
                            }
                        }

                        Text(lang.strings.livingRoomHint)
                            .font(AppFont.body)
                            .foregroundColor(AppColors.textGrey)
                            .multilineTextAlignment(.center)
                            .padding(.top, 4)
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar) // dùng ScreenHeader thay nav bar hệ thống
    }
}

#Preview {
    NavigationStack { LivingRoomView(onBack: {}) }
        .environment(LanguageManager())
}
