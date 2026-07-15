import SwiftUI

// Header màn hình: nút back + tiêu đề (+ phụ đề, + slot phải)
struct ScreenHeader: View {
    let title: String
    var subtitle: String? = nil
    var onBack: (() -> Void)? = nil
    var trailing: AnyView? = nil

    var body: some View {
        HStack {
            if let onBack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                }
                .accessibilityIdentifier("screenHeaderBack")
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 2) {
                Text(title).font(AppFont.title).foregroundColor(.white)
                if let subtitle {
                    Text(subtitle).font(AppFont.body).foregroundColor(.white.opacity(0.7))
                }
            }
            if let trailing { trailing }
        }
    }
}

#Preview {
    ZStack {
        LinearGradient.indigoBackground.ignoresSafeArea()
        ScreenHeader(title: "Ngôi nhà", subtitle: "Các phòng", onBack: {})
            .padding()
    }
}
