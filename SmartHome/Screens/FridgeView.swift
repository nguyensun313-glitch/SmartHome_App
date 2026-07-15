import SwiftUI

// Màn điều khiển TỦ LẠNH từ xa (theo mô hình LG ThinQ / SmartThings):
// nhiệt độ ngăn mát + ngăn đông, làm lạnh/đông nhanh, làm đá, eco, cảnh báo cửa
struct FridgeView: View {
    let name: String
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var fridgeTemp = 4.0   // ngăn mát: 1..7°C
    @State private var freezerTemp = -18.0 // ngăn đông: -24..-15°C
    @State private var powerCool = false
    @State private var powerFreeze = false
    @State private var iceMaker = true
    @State private var ecoMode = false
    @State private var doorAlert = true

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 20) {
                ScreenHeader(title: name, onBack: { onBack(); dismiss() })

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        tempCard(title: lang.strings.fridgeCompartment, icon: "refrigerator",
                                 value: $fridgeTemp, range: 1...7)
                        tempCard(title: lang.strings.freezerCompartment, icon: "snowflake",
                                 value: $freezerTemp, range: (-24)...(-15))

                        // 4 chế độ bật/tắt dạng lưới 2x2
                        HStack(spacing: 16) {
                            DeviceToggleCard(name: lang.strings.powerCool, systemImage: "wind", isOn: $powerCool)
                            DeviceToggleCard(name: lang.strings.powerFreeze, systemImage: "snowflake", isOn: $powerFreeze)
                        }
                        HStack(spacing: 16) {
                            DeviceToggleCard(name: lang.strings.iceMaker, systemImage: "cube", isOn: $iceMaker)
                            DeviceToggleCard(name: lang.strings.ecoMode, systemImage: "leaf", isOn: $ecoMode)
                        }

                        // Cảnh báo cửa mở: hàng chữ trắng trên nền tối
                        Toggle(isOn: $doorAlert) {
                            Text(lang.strings.doorAlert)
                                .font(.system(size: 15, weight: .medium))
                                .foregroundColor(.white)
                        }
                        .tint(AppColors.pinkAccent)
                        .padding(.horizontal, 4)
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    // Card nhiệt độ: tiêu đề + giá trị °C to màu hồng + slider
    private func tempCard(title: String, icon: String, value: Binding<Double>,
                          range: ClosedRange<Double>) -> some View {
        CardView {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: icon)
                        .font(.system(size: 20)).foregroundColor(AppColors.pinkAccent)
                    Text(title)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundColor(AppColors.indigoDeep)
                    Spacer()
                    Text("\(Int(value.wrappedValue))°C")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundColor(AppColors.pinkAccent)
                }
                Slider(value: value, in: range, step: 1)
                    .tint(AppColors.pinkAccent)
                HStack {
                    Text("\(Int(range.lowerBound))°C")
                    Spacer()
                    Text("\(Int(range.upperBound))°C")
                }
                .font(.system(size: 12)).foregroundColor(AppColors.textGrey)
            }
        }
    }
}

#Preview {
    NavigationStack { FridgeView(name: "Tủ lạnh bếp", onBack: {}) }
        .environment(LanguageManager())
}
