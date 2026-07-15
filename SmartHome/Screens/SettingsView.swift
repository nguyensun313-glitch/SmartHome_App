import SwiftUI

// Màn Cài đặt: các toggle hệ thống + đổi ngôn ngữ + phiên bản
struct SettingsView: View {
    let onBack: () -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(LanguageManager.self) private var lang

    @State private var notificationsOn = true
    @State private var soundsOn = true

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: lang.strings.settings, onBack: { onBack(); dismiss() })

                CardView {
                    VStack(spacing: 0) {
                        Toggle(isOn: $notificationsOn) {
                            settingLabel(icon: "bell", text: lang.strings.notifications)
                        }
                        .tint(AppColors.pinkAccent)
                        .padding(.vertical, 12)
                        Divider()

                        Toggle(isOn: $soundsOn) {
                            settingLabel(icon: "speaker.wave.2", text: lang.strings.sounds)
                        }
                        .tint(AppColors.pinkAccent)
                        .padding(.vertical, 12)
                        Divider()

                        // Đổi ngôn ngữ ngay trong Cài đặt
                        Button { lang.toggle() } label: {
                            HStack {
                                settingLabel(icon: "globe", text: lang.strings.language)
                                Spacer()
                                Text(lang.strings.languageName)
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(AppColors.pinkAccent)
                            }
                        }
                        .padding(.vertical, 14)
                        Divider()

                        HStack {
                            settingLabel(icon: "info.circle", text: lang.strings.version)
                            Spacer()
                            Text("1.0")
                                .font(.system(size: 14))
                                .foregroundColor(AppColors.textGrey)
                        }
                        .padding(.vertical, 14)
                    }
                }

                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private func settingLabel(icon: String, text: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(AppColors.pinkAccent)
                .frame(width: 28)
            Text(text)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(AppColors.indigoDeep)
        }
    }
}

#Preview {
    NavigationStack { SettingsView(onBack: {}) }
        .environment(LanguageManager())
}
