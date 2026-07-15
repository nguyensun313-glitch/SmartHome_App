import SwiftUI

// Ngôn ngữ app hỗ trợ
enum AppLanguage: String, CaseIterable {
    case vi, en
}

// Quản lý ngôn ngữ: lưu UserDefaults, inject qua .environment để đổi tức thì
@Observable
final class LanguageManager {
    var language: AppLanguage {
        didSet { UserDefaults.standard.set(language.rawValue, forKey: "app.language") }
    }

    var strings: AppStrings { language == .vi ? .vi : .en }

    init() {
        let saved = UserDefaults.standard.string(forKey: "app.language") ?? ""
        language = AppLanguage(rawValue: saved) ?? .vi
    }

    func toggle() {
        language = (language == .vi) ? .en : .vi
    }
}

// Bộ chuỗi hiển thị cho một ngôn ngữ (mapping key -> chữ trên UI)
struct AppStrings {
    // Welcome
    let start: String
    let welcomeTagline: String
    // Sign in
    let signInTitle: String
    let email: String
    let password: String
    let keepSignedIn: String
    let forgotPassword: String
    let orText: String
    let noAccount: String
    let signUp: String
    // Menu / tabs
    let home: String
    let menu: String
    let overview: String
    let devices: String
    let schedules: String
    let scenesTitle: String
    let statistics: String
    let settings: String
    let language: String
    let languageName: String
    let logout: String
    let profile: String
    // Settings
    let notifications: String
    let sounds: String
    let version: String
    // Profile
    let fullName: String
    let myHome: String
    let roomsUnit: String
    let saved: String
    // Rooms
    let roomsSubtitle: String
    let roomNames: [String] // 6 phòng, thứ tự khớp icon trong RoomsView
    // Devices
    let deviceNames: [String] // 4 thiết bị, thứ tự khớp icon trong DevicesView
    let active: String
    let addDevice: String
    let deviceName: String
    let deviceType: String
    let add: String
    let newDevice: String
    let deviceOn: String
    let powerLevel: String
    // Fridge
    let fridgeCompartment: String
    let freezerCompartment: String
    let powerCool: String
    let powerFreeze: String
    let iceMaker: String
    let ecoMode: String
    let doorAlert: String
    // TV
    let volume: String
    let channel: String
    let inputSource: String
    // Living room
    let livingRoom: String
    let ceilingLight: String
    let airConditioner: String
    let speaker: String
    let temperature: String
    let livingRoomHint: String
    // Device schedule (đèn)
    let livingRoomLamp: String
    let lightOn: String
    let brightness: String
    let lightColor: String
    let timer: String
    let nightMode: String
    let autoByLight: String
    let save: String
    let cancel: String
    // Dual control
    let control: String
    let floorLamp: String
    let apply: String
    let reset: String
    // Scenes: (tiêu đề, mô tả)
    let sceneItems: [(String, String)]
    // Thermostat
    let thermostatTabs: [String]
    let roomTemperature: String
    let roomHumidity: String
    let lightBrightness: String
    let speakerVolume: String
    // Climate
    let heating: String
    let adjustTemperature: String
    // Statistics
    let powerConsumption: String
    let weekCaptions: [String] // 3 trang tuần, lướt ngang
    let dailyAverage: String
    let peak: String
    let dayLabels: [String]
}

extension AppStrings {
    static let vi = AppStrings(
        start: "Bắt đầu",
        welcomeTagline: "Điều khiển toàn bộ ngôi nhà thông minh của bạn chỉ trong một chạm.",
        signInTitle: "Đăng nhập",
        email: "Email",
        password: "Mật khẩu",
        keepSignedIn: "Ghi nhớ đăng nhập",
        forgotPassword: "Quên mật khẩu?",
        orText: "Hoặc",
        noAccount: "Chưa có tài khoản?",
        signUp: "Đăng ký",
        home: "Ngôi nhà",
        menu: "Menu",
        overview: "Tổng quan",
        devices: "Thiết bị",
        schedules: "Lịch hẹn giờ",
        scenesTitle: "Kịch bản",
        statistics: "Thống kê",
        settings: "Cài đặt",
        language: "Ngôn ngữ",
        languageName: "Tiếng Việt",
        logout: "Đăng xuất",
        profile: "Hồ sơ",
        notifications: "Thông báo",
        sounds: "Âm thanh",
        version: "Phiên bản",
        fullName: "Họ tên",
        myHome: "Nhà của tôi",
        roomsUnit: "Phòng",
        saved: "Đã lưu",
        roomsSubtitle: "Các phòng",
        roomNames: ["Phòng ngủ", "Phòng khách", "Ban công", "Nhà tắm", "Phòng TV", "Nhà bếp"],
        deviceNames: ["Đèn phòng khách", "Ổ cắm thông minh", "Điều hòa", "Loa nhạc"],
        active: "Đang hoạt động",
        addDevice: "Thêm thiết bị",
        deviceName: "Tên thiết bị",
        deviceType: "Loại thiết bị",
        add: "Thêm",
        newDevice: "Thiết bị mới",
        deviceOn: "Bật thiết bị",
        powerLevel: "Công suất",
        fridgeCompartment: "Ngăn mát",
        freezerCompartment: "Ngăn đông",
        powerCool: "Làm lạnh nhanh",
        powerFreeze: "Đông nhanh",
        iceMaker: "Làm đá",
        ecoMode: "Tiết kiệm điện",
        doorAlert: "Cảnh báo cửa mở",
        volume: "Âm lượng",
        channel: "Kênh",
        inputSource: "Nguồn vào",
        livingRoom: "Phòng khách",
        ceilingLight: "Đèn trần",
        airConditioner: "Điều hòa",
        speaker: "Loa nhạc",
        temperature: "Nhiệt độ",
        livingRoomHint: "Chạm để bật tắt thiết bị, kéo thanh trượt để chỉnh nhiệt độ mong muốn.",
        livingRoomLamp: "Đèn phòng khách",
        lightOn: "Bật đèn",
        brightness: "Độ sáng",
        lightColor: "Màu ánh sáng",
        timer: "Hẹn giờ",
        nightMode: "Chế độ ban đêm",
        autoByLight: "Tự động theo ánh sáng",
        save: "Lưu",
        cancel: "Huỷ",
        control: "Điều khiển",
        floorLamp: "Đèn sàn",
        apply: "Áp dụng",
        reset: "Đặt lại",
        sceneItems: [
            ("Buổi sáng", "Mở rèm, bật đèn dịu, khởi động cà phê."),
            ("Về nhà", "Bật đèn phòng khách và điều hòa 24°."),
            ("Đi ngủ", "Tắt toàn bộ đèn, khóa cửa, bật đèn ngủ."),
            ("Vắng nhà", "Tắt thiết bị, bật cảm biến an ninh."),
        ],
        thermostatTabs: ["Nhiệt độ", "Độ ẩm", "Đèn", "Loa"],
        roomTemperature: "Nhiệt độ phòng",
        roomHumidity: "Độ ẩm phòng",
        lightBrightness: "Độ sáng đèn",
        speakerVolume: "Âm lượng loa",
        heating: "Sưởi ấm",
        adjustTemperature: "Chỉnh nhiệt độ",
        powerConsumption: "Điện tiêu thụ",
        weekCaptions: ["Tuần 1, Tháng 7 2026", "Tuần 2, Tháng 7 2026", "Tuần 3, Tháng 7 2026"],
        dailyAverage: "Trung bình ngày",
        peak: "Cao nhất",
        dayLabels: ["T2", "T3", "T4", "T5", "T6", "T7", "CN"]
    )

    static let en = AppStrings(
        start: "Get started",
        welcomeTagline: "Control your entire smart home with just one touch.",
        signInTitle: "Sign in",
        email: "Email",
        password: "Password",
        keepSignedIn: "Keep me signed in",
        forgotPassword: "Forgot password?",
        orText: "Or",
        noAccount: "Don't have an account?",
        signUp: "Sign up",
        home: "My Home",
        menu: "Menu",
        overview: "Overview",
        devices: "Devices",
        schedules: "Schedules",
        scenesTitle: "Scenes",
        statistics: "Statistics",
        settings: "Settings",
        language: "Language",
        languageName: "English",
        logout: "Log out",
        profile: "Profile",
        notifications: "Notifications",
        sounds: "Sounds",
        version: "Version",
        fullName: "Full name",
        myHome: "My home",
        roomsUnit: "Rooms",
        saved: "Saved",
        roomsSubtitle: "Rooms",
        roomNames: ["Bedroom", "Living room", "Balcony", "Bathroom", "TV room", "Kitchen"],
        deviceNames: ["Living room lamp", "Smart plug", "Air conditioner", "Speaker"],
        active: "Active",
        addDevice: "Add device",
        deviceName: "Device name",
        deviceType: "Device type",
        add: "Add",
        newDevice: "New device",
        deviceOn: "Power on",
        powerLevel: "Power level",
        fridgeCompartment: "Fridge compartment",
        freezerCompartment: "Freezer",
        powerCool: "Power cool",
        powerFreeze: "Power freeze",
        iceMaker: "Ice maker",
        ecoMode: "Eco mode",
        doorAlert: "Door open alert",
        volume: "Volume",
        channel: "Channel",
        inputSource: "Input source",
        livingRoom: "Living room",
        ceilingLight: "Ceiling light",
        airConditioner: "Air conditioner",
        speaker: "Speaker",
        temperature: "Temperature",
        livingRoomHint: "Tap to toggle devices, drag the slider to set your target temperature.",
        livingRoomLamp: "Living room lamp",
        lightOn: "Light on",
        brightness: "Brightness",
        lightColor: "Light color",
        timer: "Timer",
        nightMode: "Night mode",
        autoByLight: "Auto by ambient light",
        save: "Save",
        cancel: "Cancel",
        control: "Control",
        floorLamp: "Floor lamp",
        apply: "Apply",
        reset: "Reset",
        sceneItems: [
            ("Morning", "Open curtains, soft lights, start the coffee."),
            ("Coming home", "Turn on living room lights and AC at 24°."),
            ("Bedtime", "Turn off all lights, lock doors, night lamp on."),
            ("Away", "Turn off devices, arm security sensors."),
        ],
        thermostatTabs: ["Temperature", "Humidity", "Light", "Speaker"],
        roomTemperature: "Room temperature",
        roomHumidity: "Room humidity",
        lightBrightness: "Light brightness",
        speakerVolume: "Speaker volume",
        heating: "Heating",
        adjustTemperature: "Adjust temperature",
        powerConsumption: "Power consumption",
        weekCaptions: ["Week 1, July 2026", "Week 2, July 2026", "Week 3, July 2026"],
        dailyAverage: "Daily average",
        peak: "Peak",
        dayLabels: ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
    )
}
