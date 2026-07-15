import SwiftUI

// Nút viền hồng, nền trong suốt
struct SecondaryButton: View {
    let title: String
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            Text(title.uppercased())
                .font(AppFont.label).kerning(1)
                .foregroundColor(AppColors.pinkAccent)
                .frame(maxWidth: .infinity, minHeight: 52)
        }
        .overlay(RoundedRectangle(cornerRadius: AppRadius.control)
            .stroke(AppColors.pinkAccent, lineWidth: 1.5))
    }
}

#Preview {
    SecondaryButton(title: "Huỷ", action: {})
        .padding()
}
