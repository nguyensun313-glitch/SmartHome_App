import SwiftUI

// Root: chuyển giữa luồng đăng nhập và app chính
// mapping state: chưa đăng nhập -> Welcome/SignIn, đã đăng nhập -> MainTabView
struct ContentView: View {
    @State private var isLoggedIn = false
    @State private var showSignIn = false
    var body: some View {
        if isLoggedIn {
            // Đăng xuất -> quay về màn Welcome
            MainTabView(onLogout: { isLoggedIn = false; showSignIn = false })
        } else if showSignIn {
            SignInView(onSignIn: { isLoggedIn = true }, onSignUp: {}, onBack: { showSignIn = false })
        } else {
            WelcomeView(onStart: { showSignIn = true })
        }
    }
}

#Preview {
    ContentView()
        .environment(LanguageManager())
}
