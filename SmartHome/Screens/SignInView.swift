import SwiftUI

// 5.2 — Màn đăng nhập: nền trắng, form email + mật khẩu (state cục bộ, không gọi API)
struct SignInView: View {
    let onSignIn: () -> Void
    let onSignUp: () -> Void
    var onBack: (() -> Void)? = nil // quay về màn Welcome
    @Environment(LanguageManager.self) private var lang

    @State private var email = ""
    @State private var password = ""
    @State private var isKept = false // ghi nhớ đăng nhập

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Mũi tên quay lại Welcome — đồng bộ với các màn khác
            if let onBack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(AppColors.indigoDeep)
                }
                .accessibilityIdentifier("signInBack")
                .padding(.top, 8)
            }

            Text(lang.strings.signInTitle)
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(AppColors.indigoDeep)
                .padding(.top, 8)

            TextField(lang.strings.email, text: $email)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .padding()
                .overlay(RoundedRectangle(cornerRadius: AppRadius.field)
                    .stroke(AppColors.fieldBorder))

            SecureField(lang.strings.password, text: $password)
                .padding()
                .overlay(RoundedRectangle(cornerRadius: AppRadius.field)
                    .stroke(AppColors.fieldBorder))

            HStack {
                // Ô checkmark toggle "ghi nhớ đăng nhập"
                Button { isKept.toggle() } label: {
                    Image(systemName: isKept ? "checkmark.square.fill" : "square")
                        .foregroundColor(AppColors.pinkAccent)
                }
                Text(lang.strings.keepSignedIn)
                    .font(AppFont.body)
                    .foregroundColor(AppColors.indigoDeep)
                Spacer()
                Text(lang.strings.forgotPassword)
                    .font(AppFont.body)
                    .foregroundColor(AppColors.textGrey)
            }

            PrimaryButton(title: lang.strings.signInTitle, action: onSignIn)

            Text(lang.strings.orText)
                .font(AppFont.body)
                .foregroundColor(AppColors.textGrey)
                .frame(maxWidth: .infinity)

            HStack(spacing: 16) {
                SecondaryButton(title: "Google", action: {})
                SecondaryButton(title: "Apple", action: {})
            }

            Spacer()

            HStack(spacing: 4) {
                Text(lang.strings.noAccount)
                    .font(AppFont.body)
                    .foregroundColor(AppColors.textGrey)
                Button(action: onSignUp) {
                    Text(lang.strings.signUp)
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(AppColors.pinkAccent)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.bottom, 8)
        }
        .padding(.horizontal, 24)
        .background(Color.white)
    }
}

#Preview {
    SignInView(onSignIn: {}, onSignUp: {})
        .environment(LanguageManager())
}
