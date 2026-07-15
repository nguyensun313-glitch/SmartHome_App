import SwiftUI

// 5.5 — Điều khiển đèn: bật/tắt, độ sáng, màu ánh sáng, hẹn giờ
struct DeviceScheduleView: View {
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var isLightOn = true
    @State private var brightness = 0.7
    @State private var selectedColorIndex = 1 // chấm màu đang chọn
    @State private var nightMode = false
    @State private var autoByLight = true

    // 5 màu ánh sáng chọn nhanh
    private let lightColors: [Color] = [.red, AppColors.pinkAccent, .yellow, .green, .blue]

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 20) {
                ScreenHeader(title: lang.strings.livingRoomLamp, onBack: { onBack(); dismiss() })

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        CardView {
                            VStack(spacing: 18) {
                                // 1. Bật đèn
                                Toggle(isOn: $isLightOn) {
                                    Text(lang.strings.lightOn)
                                        .font(.system(size: 15, weight: .semibold))
                                        .foregroundColor(AppColors.indigoDeep)
                                }
                                .tint(AppColors.pinkAccent)

                                // 2. Độ sáng
                                VStack(alignment: .leading, spacing: 8) {
                                    Text(lang.strings.brightness)
                                        .font(.system(size: 14))
                                        .foregroundColor(AppColors.textGrey)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    HStack(spacing: 12) {
                                        Slider(value: $brightness)
                                            .tint(AppColors.pinkAccent)
                                        Image(systemName: "sun.max")
                                            .foregroundColor(AppColors.pinkAccent)
                                    }
                                }

                                // 3. Màu ánh sáng: chấm đang chọn có viền
                                VStack(alignment: .leading, spacing: 10) {
                                    Text(lang.strings.lightColor)
                                        .font(.system(size: 14))
                                        .foregroundColor(AppColors.textGrey)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    HStack(spacing: 16) {
                                        ForEach(lightColors.indices, id: \.self) { i in
                                            Button { selectedColorIndex = i } label: {
                                                Circle()
                                                    .fill(lightColors[i])
                                                    .frame(width: 30, height: 30)
                                                    .overlay(
                                                        Circle()
                                                            .stroke(AppColors.indigoDeep,
                                                                    lineWidth: selectedColorIndex == i ? 2.5 : 0)
                                                            .padding(-4)
                                                    )
                                            }
                                        }
                                        Spacer()
                                    }
                                }

                                // 4. Nút hẹn giờ (kiểu PrimaryButton kèm icon clock)
                                Button {} label: {
                                    HStack(spacing: 8) {
                                        Image(systemName: "clock")
                                        Text(lang.strings.timer.uppercased()).font(AppFont.label).kerning(1)
                                    }
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity, minHeight: 52)
                                }
                                .background(AppColors.pinkAccent)
                                .clipShape(RoundedRectangle(cornerRadius: AppRadius.control))
                            }
                        }

                        // 2 toggle phụ trên nền gradient, chữ trắng
                        Toggle(isOn: $nightMode) {
                            Text(lang.strings.nightMode)
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(.white)
                        }
                        .tint(AppColors.pinkAccent)
                        .padding(.horizontal, 4)

                        Toggle(isOn: $autoByLight) {
                            Text(lang.strings.autoByLight)
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(.white)
                        }
                        .tint(AppColors.pinkAccent)
                        .padding(.horizontal, 4)
                    }
                }

                HStack(spacing: 16) {
                    PrimaryButton(title: lang.strings.save, action: {})
                    SecondaryButton(title: lang.strings.cancel, action: { onBack(); dismiss() })
                }
                .padding(.bottom, 8)
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    NavigationStack { DeviceScheduleView(onBack: {}) }
        .environment(LanguageManager())
}
