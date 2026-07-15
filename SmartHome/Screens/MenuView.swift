import SwiftUI

// 5.3 — Menu: header indigo + card trắng chứa danh sách dòng menu
struct MenuView: View {
    // Hành động của một dòng menu
    private enum RowAction {
        case push(Route)   // push màn trong NavigationStack
        case tab(Int)      // nhảy sang tab khác
    }

    var onSwitchTab: ((Int) -> Void)? = nil
    var onLogout: (() -> Void)? = nil
    @Environment(LanguageManager.self) private var lang

    // Danh sách dòng menu: (nhãn, SF Symbol, hành động)
    private var items: [(label: String, icon: String, action: RowAction)] {
        let s = lang.strings
        return [
            (s.overview, "square.grid.2x2", .tab(0)),      // Tổng quan -> tab Nhà
            (s.devices, "square.grid.2x2", .tab(1)),       // Thiết bị -> tab Thiết bị
            (s.schedules, "clock", .push(.deviceSchedule)),
            (s.scenesTitle, "list.bullet", .push(.scenes)),
            (s.statistics, "chart.bar", .tab(2)),          // Thống kê -> tab Thống kê
            (s.settings, "gearshape", .push(.settings)),
        ]
    }

    var body: some View {
        ZStack {
            LinearGradient.indigoBackground.ignoresSafeArea()
            VStack(spacing: 24) {
                ScreenHeader(
                    title: lang.strings.home,
                    subtitle: lang.strings.menu,
                    trailing: AnyView(
                        Image(systemName: "person")
                            .font(.system(size: 18))
                            .foregroundColor(.white)
                            .padding(10)
                            .background(Circle().fill(.white.opacity(0.15)))
                            .padding(.leading, 8)
                    )
                )

                CardView {
                    VStack(spacing: 0) {
                        ForEach(items.indices, id: \.self) { i in
                            switch items[i].action {
                            case .push(let route):
                                NavigationLink(value: route) {
                                    rowContent(label: items[i].label, icon: items[i].icon)
                                }
                            case .tab(let index):
                                Button { onSwitchTab?(index) } label: {
                                    rowContent(label: items[i].label, icon: items[i].icon)
                                }
                            }
                            Divider()
                        }

                        // Dòng đổi ngôn ngữ: bấm để chuyển Việt <-> Anh
                        Button { lang.toggle() } label: {
                            HStack(spacing: 14) {
                                Image(systemName: "globe")
                                    .font(.system(size: 18))
                                    .foregroundColor(AppColors.pinkAccent)
                                    .frame(width: 28)
                                Text(lang.strings.language)
                                    .font(.system(size: 15, weight: .medium))
                                    .foregroundColor(AppColors.indigoDeep)
                                Spacer()
                                Text(lang.strings.languageName)
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(AppColors.pinkAccent)
                            }
                            .padding(.vertical, 14)
                        }
                        .accessibilityIdentifier("languageRow")
                        Divider()

                        // Đăng xuất -> ContentView đưa về màn Welcome
                        Button { onLogout?() } label: {
                            rowContent(label: lang.strings.logout, icon: "rectangle.portrait.and.arrow.right")
                        }
                    }
                }

                Spacer()
            }
            .padding(.horizontal, 20)
        }
    }

    private func rowContent(label: String, icon: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(AppColors.pinkAccent)
                .frame(width: 28)
            Text(label)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(AppColors.indigoDeep)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(AppColors.textGrey)
        }
        .padding(.vertical, 14)
    }
}

#Preview {
    NavigationStack { MenuView() }
        .environment(LanguageManager())
}
