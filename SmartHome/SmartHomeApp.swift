import SwiftUI

@main
struct SmartHomeApp: App {
    // Quản lý ngôn ngữ dùng chung toàn app
    @State private var languageManager = LanguageManager()

    init() {
        // Hỗ trợ UI test: truyền -reset-devices 1 để xoá thiết bị đã thêm, test chạy độc lập
        if UserDefaults.standard.bool(forKey: "reset-devices") {
            UserDefaults.standard.removeObject(forKey: "devices.added")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(languageManager)
        }
    }
}
