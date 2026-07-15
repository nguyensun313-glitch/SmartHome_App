import SwiftUI

// 5.9 — 2 thanh trượt DỌC điều khiển độc lập
struct DualControlView: View {
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var value1 = 0.67
    @State private var value2 = 0.36

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: lang.strings.control, onBack: { onBack(); dismiss() })

                HStack(spacing: 16) {
                    verticalSliderCard(title: lang.strings.ceilingLight, icon: "lightbulb", value: $value1)
                    verticalSliderCard(title: lang.strings.floorLamp, icon: "lamp.floor", value: $value2)
                }

                Spacer()

                HStack(spacing: 16) {
                    PrimaryButton(title: lang.strings.apply, action: {})
                    // Đặt lại về giá trị mặc định ban đầu
                    SecondaryButton(title: lang.strings.reset, action: { value1 = 0.67; value2 = 0.36 })
                }
                .padding(.bottom, 8)
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private func verticalSliderCard(title: String, icon: String, value: Binding<Double>) -> some View {
        CardView {
            VStack(spacing: 16) {
                Text(title)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(AppColors.indigoDeep)

                // Slider dọc: Slider mặc định nằm ngang (dài 180) -> xoay -90°,
                // sau khi xoay phải ép lại frame hẹp (44 x 180) để layout không chiếm bề ngang
                Slider(value: value)
                    .tint(AppColors.pinkAccent)
                    .frame(width: 180)
                    .rotationEffect(.degrees(-90))
                    .frame(width: 44, height: 180)

                // Phần trăm hiển thị đổi thật theo slider
                Text("\(Int(value.wrappedValue * 100))%")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(AppColors.pinkAccent)

                Button {} label: {
                    Image(systemName: icon)
                        .font(.system(size: 16))
                        .foregroundColor(AppColors.pinkAccent)
                        .padding(10)
                        .background(Circle().stroke(AppColors.fieldBorder))
                }
            }
        }
    }
}

#Preview {
    NavigationStack { DualControlView(onBack: {}) }
        .environment(LanguageManager())
}
