import SwiftUI

// Khung card trắng bo góc dùng chung
struct CardView<Content: View>: View {
    var padding: CGFloat = 20
    var radius: CGFloat = 20
    @ViewBuilder var content: () -> Content
    var body: some View {
        VStack { content() }
            .padding(padding)
            .frame(maxWidth: .infinity)
            .background(AppColors.cardWhite)
            .clipShape(RoundedRectangle(cornerRadius: radius))
    }
}

#Preview {
    ZStack {
        LinearGradient.indigoBackground.ignoresSafeArea()
        CardView {
            Text("Nội dung card").foregroundColor(AppColors.indigoDeep)
        }
        .padding()
    }
}
