import SwiftUI

// Bottom nav 5 tab, mỗi tab có NavigationStack riêng + navigationDestination cho Route
struct MainTabView: View {
    var onLogout: () -> Void = {}
    @Environment(LanguageManager.self) private var lang

    @State private var selectedTab = 0 // menu "Tổng quan/Thiết bị/Thống kê" nhảy tab qua state này

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                RoomsView()
                    .navigationDestination(for: Route.self) { route in destination(route) }
            }.tabItem { Image(systemName: "house") }.tag(0)

            NavigationStack {
                DevicesView()
                    .navigationDestination(for: Route.self) { route in destination(route) }
            }.tabItem { Image(systemName: "square.grid.2x2") }.tag(1)

            NavigationStack { StatisticsView() }.tabItem { Image(systemName: "chart.bar") }.tag(2)
            NavigationStack {
                MenuView(onSwitchTab: { selectedTab = $0 }, onLogout: onLogout)
                    .navigationDestination(for: Route.self) { route in destination(route) }
            }.tabItem { Image(systemName: "gearshape") }.tag(3)
            NavigationStack { ProfileView(onLogout: onLogout) }.tabItem { Image(systemName: "person") }.tag(4)
        }
        .tint(AppColors.pinkAccent)
    }

    @ViewBuilder
    private func destination(_ route: Route) -> some View {
        switch route {
        case .livingRoom:     LivingRoomView { }        // onBack: pop tự động qua nút back của NavigationStack
        case .deviceSchedule: DeviceScheduleView { }
        case .thermostat:     ThermostatView { }
        case .dualControl:    DualControlView { }
        case .scenes:         ScenesView { }
        case .climate:        ClimateView { }
        case .settings:       SettingsView { }
        case .fridge(let name):             FridgeView(name: name, onBack: {})
        case .tv(let name):                 TvView(name: name, onBack: {})
        case .generic(let name, let icon):  GenericDeviceView(name: name, icon: icon, onBack: {})
        }
    }
}

#Preview {
    MainTabView()
        .environment(LanguageManager())
}
