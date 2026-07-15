import SwiftUI

// 5.1 — Màn chào mừng: nền gradient indigo, logo bóng đèn, nút Bắt đầu
struct WelcomeView: View {
    let onStart: () -> Void
    @Environment(LanguageManager.self) private var lang

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 32) {
                // Nút đổi ngôn ngữ nhanh ở góc phải
                HStack {
                    Spacer()
                    Button { lang.toggle() } label: {
                        Text(lang.language == .vi ? "EN" : "VI")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 14).padding(.vertical, 7)
                            .background(Capsule().stroke(.white.opacity(0.6), lineWidth: 1))
                    }
                    .accessibilityIdentifier("languageToggle")
                }
                Spacer()
                Text("SMART HOME")
                    .font(.system(size: 40, weight: .bold))
                    .kerning(2)
                    .foregroundColor(.white)
                Image(systemName: "lightbulb")
                    .font(.system(size: 140, weight: .thin))
                    .foregroundColor(.white)
                Spacer()
                PrimaryButton(title: lang.strings.start, action: onStart)
                Text(lang.strings.welcomeTagline)
                    .font(AppFont.body)
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.bottom, 8)
            }
            .padding(.horizontal, 24)
        }
    }
}

#Preview {
    WelcomeView(onStart: {})
        .environment(LanguageManager())
}
