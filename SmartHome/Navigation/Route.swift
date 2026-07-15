import Foundation

// Các đích điều hướng push từ trong tab
enum Route: Hashable {
    case livingRoom, deviceSchedule, thermostat, dualControl, scenes, climate, settings
    // Màn điều khiển theo thiết bị: mang theo tên thiết bị để hiển thị đúng tiêu đề
    case fridge(name: String)
    case tv(name: String)
    case generic(name: String, icon: String)
}
