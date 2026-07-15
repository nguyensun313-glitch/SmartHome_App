import SwiftUI

// Màn Hồ sơ (tab 5): avatar + form sửa tên/email lưu thật vào UserDefaults + thống kê nhà
struct ProfileView: View {
    var onLogout: (() -> Void)? = nil
    @Environment(LanguageManager.self) private var lang

    // Hồ sơ lưu bền vững qua UserDefaults
    @AppStorage("profile.name") private var savedName = "Minh Quang"
    @AppStorage("profile.email") private var savedEmail = "leminhquangdev@gmail.com"

    // State nhập liệu cục bộ, bấm Lưu mới ghi xuống UserDefaults
    @State private var name = ""
    @State private var email = ""
    @State private var showSaved = false

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(title: lang.strings.profile)

                ScrollView(showsIndicators: false) {
                    scrollContent
                }
                .scrollDismissesKeyboard(.immediately) // vuốt là ẩn bàn phím để bấm nút Lưu
            }
            .padding(.horizontal, 20)
        }
        .onAppear {
            // Nạp giá trị đã lưu vào form khi mở màn
            name = savedName
            email = savedEmail
            showSaved = false
        }
    }

    private var scrollContent: some View {
                    VStack(spacing: 20) {
                        // Avatar + tên hiển thị
                        VStack(spacing: 10) {
                            Image(systemName: "person.crop.circle.fill")
                                .font(.system(size: 84))
                                .foregroundColor(.white.opacity(0.9))
                            Text(savedName)
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white)
                            Text(savedEmail)
                                .font(.system(size: 13))
                                .foregroundColor(.white.opacity(0.7))
                        }

                        // Form sửa hồ sơ
                        CardView {
                            VStack(alignment: .leading, spacing: 14) {
                                Text(lang.strings.fullName)
                                    .font(.system(size: 13))
                                    .foregroundColor(AppColors.textGrey)
                                TextField(lang.strings.fullName, text: $name)
                                    .padding(12)
                                    .overlay(RoundedRectangle(cornerRadius: AppRadius.field)
                                        .stroke(AppColors.fieldBorder))

                                Text(lang.strings.email)
                                    .font(.system(size: 13))
                                    .foregroundColor(AppColors.textGrey)
                                TextField(lang.strings.email, text: $email)
                                    .keyboardType(.emailAddress)
                                    .textInputAutocapitalization(.never)
                                    .padding(12)
                                    .overlay(RoundedRectangle(cornerRadius: AppRadius.field)
                                        .stroke(AppColors.fieldBorder))

                                if showSaved {
                                    HStack(spacing: 6) {
                                        Image(systemName: "checkmark.circle.fill")
                                        Text(lang.strings.saved)
                                    }
                                    .font(.system(size: 13, weight: .semibold))
                                    .foregroundColor(AppColors.pinkAccent)
                                }
                            }
                        }

                        // Thống kê nhà: khớp mock data (6 phòng, 4 thiết bị, 4 kịch bản)
                        CardView {
                            VStack(spacing: 12) {
                                Text(lang.strings.myHome)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(AppColors.indigoDeep)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                HStack {
                                    statColumn(value: "6", label: lang.strings.roomsUnit)
                                    statColumn(value: "4", label: lang.strings.devices)
                                    statColumn(value: "4", label: lang.strings.scenesTitle)
                                }
                            }
                        }

                        PrimaryButton(title: lang.strings.save) {
                            // mapping state: ghi state cục bộ xuống UserDefaults
                            savedName = name
                            savedEmail = email
                            withAnimation { showSaved = true }
                        }

                        SecondaryButton(title: lang.strings.logout) { onLogout?() }
                            .padding(.bottom, 8)
                    }
    }

    private func statColumn(value: String, label: String) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(AppColors.pinkAccent)
            Text(label)
                .font(.system(size: 13))
                .foregroundColor(AppColors.textGrey)
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    NavigationStack { ProfileView() }
        .environment(LanguageManager())
}
