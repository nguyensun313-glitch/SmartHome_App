import SwiftUI

// Card trắng: icon + tên thiết bị + Toggle
struct DeviceToggleCard: View {
    let name: String
    let systemImage: String
    @Binding var isOn: Bool
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: systemImage)
                .font(.system(size: 28)).foregroundColor(AppColors.pinkAccent)
            Text(name).font(.system(size: 14, weight: .semibold))
                .foregroundColor(AppColors.indigoDeep)
            Toggle("", isOn: $isOn).labelsHidden().tint(AppColors.pinkAccent)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(AppColors.cardWhite)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.card))
    }
}

#Preview {
    ZStack {
        LinearGradient.indigoBackground.ignoresSafeArea()
        DeviceToggleCard(name: "Đèn trần", systemImage: "lightbulb", isOn: .constant(true))
            .padding()
    }
}
