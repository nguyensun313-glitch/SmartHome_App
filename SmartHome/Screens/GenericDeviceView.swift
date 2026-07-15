import SwiftUI

// Màn điều khiển chung cho loại thiết bị chưa có màn chuyên biệt (dự phòng)
struct GenericDeviceView: View {
    let name: String
    let icon: String
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var isOn = true
    @State private var powerLevel = 0.5

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: name, onBack: { onBack(); dismiss() })

                CardView {
                    VStack(spacing: 16) {
                        Image(systemName: icon)
                            .font(.system(size: 56))
                            .foregroundColor(AppColors.pinkAccent)

                        Toggle(isOn: $isOn) {
                            Text(lang.strings.deviceOn)
                                .font(.system(size: 15, weight: .semibold))
                                .foregroundColor(AppColors.indigoDeep)
                        }
                        .tint(AppColors.pinkAccent)

                        HStack {
                            Text(lang.strings.powerLevel)
                                .font(.system(size: 14)).foregroundColor(AppColors.textGrey)
                            Spacer()
                            Text("\(Int(powerLevel * 100))%")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(AppColors.pinkAccent)
                        }
                        Slider(value: $powerLevel)
                            .tint(AppColors.pinkAccent)
                            .disabled(!isOn) // tắt thiết bị thì khóa công suất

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

                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    NavigationStack { GenericDeviceView(name: "Thiết bị mới", icon: "tv", onBack: {}) }
        .environment(LanguageManager())
}
