import SwiftUI

// Nút hồng đặc, chữ in hoa
struct PrimaryButton: View {
    let title: String
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text(title.uppercased())
                .font(AppFont.label).kerning(1)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, minHeight: 52)
        }
        .background(AppColors.pinkAccent)
        .clipShape(RoundedRectangle(cornerRadius: AppRadius.control))
    }
}

#Preview {
    PrimaryButton(title: "Bắt đầu", action: {})
        .padding()
}
