import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage { vi, en }

/// Quản lý ngôn ngữ: notify toàn app khi đổi, lưu SharedPreferences
class LanguageController extends ChangeNotifier {
  LanguageController(this._prefs) {
    final saved = _prefs.getString('app.language');
    _language = saved == 'en' ? AppLanguage.en : AppLanguage.vi;
  }

  final SharedPreferences _prefs;
  late AppLanguage _language;

  AppLanguage get language => _language;
  AppStrings get strings => _language == AppLanguage.vi ? AppStrings.vi : AppStrings.en;

  void toggle() {
    _language = _language == AppLanguage.vi ? AppLanguage.en : AppLanguage.vi;
    _prefs.setString('app.language', _language.name);
    notifyListeners();
  }
}

/// Truy cập LanguageController từ mọi widget: LanguageScope.of(context)
class LanguageScope extends InheritedNotifier<LanguageController> {
  const LanguageScope({super.key, required super.notifier, required super.child});

  static LanguageController of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LanguageScope>()!.notifier!;
}

/// Bộ chuỗi hiển thị cho một ngôn ngữ
class AppStrings {
  const AppStrings({
    required this.start,
    required this.welcomeTagline,
    required this.signInTitle,
    required this.email,
    required this.password,
    required this.keepSignedIn,
    required this.forgotPassword,
    required this.orText,
    required this.noAccount,
    required this.signUp,
    required this.home,
    required this.menu,
    required this.overview,
    required this.devices,
    required this.schedules,
    required this.scenesTitle,
    required this.statistics,
    required this.settings,
    required this.language,
    required this.languageName,
    required this.logout,
    required this.profile,
    required this.notifications,
    required this.sounds,
    required this.version,
    required this.fullName,
    required this.myHome,
    required this.roomsUnit,
    required this.saved,
    required this.roomsSubtitle,
    required this.roomNames,
    required this.deviceNames,
    required this.active,
    required this.addDevice,
    required this.deviceName,
    required this.deviceType,
    required this.add,
    required this.newDevice,
    required this.deviceOn,
    required this.powerLevel,
    required this.fridgeCompartment,
    required this.freezerCompartment,
    required this.powerCool,
    required this.powerFreeze,
    required this.iceMaker,
    required this.ecoMode,
    required this.doorAlert,
    required this.volume,
    required this.channel,
    required this.inputSource,
    required this.livingRoom,
    required this.ceilingLight,
    required this.airConditioner,
    required this.speaker,
    required this.temperature,
    required this.livingRoomHint,
    required this.livingRoomLamp,
    required this.lightOn,
    required this.brightness,
    required this.lightColor,
    required this.timer,
    required this.nightMode,
    required this.autoByLight,
    required this.save,
    required this.cancel,
    required this.control,
    required this.floorLamp,
    required this.apply,
    required this.reset,
    required this.sceneItems,
    required this.thermostatTabs,
    required this.roomTemperature,
    required this.roomHumidity,
    required this.lightBrightness,
    required this.speakerVolume,
    required this.heating,
    required this.adjustTemperature,
    required this.powerConsumption,
    required this.weekCaptions,
    required this.dailyAverage,
    required this.peak,
    required this.dayLabels,
  });

  final String start, welcomeTagline;
  final String signInTitle, email, password, keepSignedIn, forgotPassword, orText, noAccount, signUp;
  final String home, menu, overview, devices, schedules, scenesTitle, statistics, settings;
  final String language, languageName, logout, profile;
  final String notifications, sounds, version;
  final String fullName, myHome, roomsUnit, saved;
  final String roomsSubtitle;
  final List<String> roomNames;
  final List<String> deviceNames;
  final String active, addDevice;
  final String deviceName, deviceType, add, newDevice;
  final String deviceOn, powerLevel;
  final String fridgeCompartment, freezerCompartment, powerCool, powerFreeze, iceMaker, ecoMode, doorAlert;
  final String volume, channel, inputSource;
  final String livingRoom, ceilingLight, airConditioner, speaker, temperature, livingRoomHint;
  final String livingRoomLamp, lightOn, brightness, lightColor, timer, nightMode, autoByLight, save, cancel;
  final String control, floorLamp, apply, reset;
  final List<(String, String)> sceneItems;
  final List<String> thermostatTabs;
  final String roomTemperature, roomHumidity, lightBrightness, speakerVolume;
  final String heating, adjustTemperature;
  final String powerConsumption;
  final List<String> weekCaptions; // 3 trang tuần, lướt ngang
  final String dailyAverage, peak;
  final List<String> dayLabels;

  static const vi = AppStrings(
    start: 'Bắt đầu',
    welcomeTagline: 'Điều khiển toàn bộ ngôi nhà thông minh của bạn chỉ trong một chạm.',
    signInTitle: 'Đăng nhập',
    email: 'Email',
    password: 'Mật khẩu',
    keepSignedIn: 'Ghi nhớ đăng nhập',
    forgotPassword: 'Quên mật khẩu?',
    orText: 'Hoặc',
    noAccount: 'Chưa có tài khoản?',
    signUp: 'Đăng ký',
    home: 'Ngôi nhà',
    menu: 'Menu',
    overview: 'Tổng quan',
    devices: 'Thiết bị',
    schedules: 'Lịch hẹn giờ',
    scenesTitle: 'Kịch bản',
    statistics: 'Thống kê',
    settings: 'Cài đặt',
    language: 'Ngôn ngữ',
    languageName: 'Tiếng Việt',
    logout: 'Đăng xuất',
    profile: 'Hồ sơ',
    notifications: 'Thông báo',
    sounds: 'Âm thanh',
    version: 'Phiên bản',
    fullName: 'Họ tên',
    myHome: 'Nhà của tôi',
    roomsUnit: 'Phòng',
    saved: 'Đã lưu',
    roomsSubtitle: 'Các phòng',
    roomNames: ['Phòng ngủ', 'Phòng khách', 'Ban công', 'Nhà tắm', 'Phòng TV', 'Nhà bếp'],
    deviceNames: ['Đèn phòng khách', 'Ổ cắm thông minh', 'Điều hòa', 'Loa nhạc'],
    active: 'Đang hoạt động',
    addDevice: 'Thêm thiết bị',
    deviceName: 'Tên thiết bị',
    deviceType: 'Loại thiết bị',
    add: 'Thêm',
    newDevice: 'Thiết bị mới',
    deviceOn: 'Bật thiết bị',
    powerLevel: 'Công suất',
    fridgeCompartment: 'Ngăn mát',
    freezerCompartment: 'Ngăn đông',
    powerCool: 'Làm lạnh nhanh',
    powerFreeze: 'Đông nhanh',
    iceMaker: 'Làm đá',
    ecoMode: 'Tiết kiệm điện',
    doorAlert: 'Cảnh báo cửa mở',
    volume: 'Âm lượng',
    channel: 'Kênh',
    inputSource: 'Nguồn vào',
    livingRoom: 'Phòng khách',
    ceilingLight: 'Đèn trần',
    airConditioner: 'Điều hòa',
    speaker: 'Loa nhạc',
    temperature: 'Nhiệt độ',
    livingRoomHint: 'Chạm để bật tắt thiết bị, kéo thanh trượt để chỉnh nhiệt độ mong muốn.',
    livingRoomLamp: 'Đèn phòng khách',
    lightOn: 'Bật đèn',
    brightness: 'Độ sáng',
    lightColor: 'Màu ánh sáng',
    timer: 'Hẹn giờ',
    nightMode: 'Chế độ ban đêm',
    autoByLight: 'Tự động theo ánh sáng',
    save: 'Lưu',
    cancel: 'Huỷ',
    control: 'Điều khiển',
    floorLamp: 'Đèn sàn',
    apply: 'Áp dụng',
    reset: 'Đặt lại',
    sceneItems: [
      ('Buổi sáng', 'Mở rèm, bật đèn dịu, khởi động cà phê.'),
      ('Về nhà', 'Bật đèn phòng khách và điều hòa 24°.'),
      ('Đi ngủ', 'Tắt toàn bộ đèn, khóa cửa, bật đèn ngủ.'),
      ('Vắng nhà', 'Tắt thiết bị, bật cảm biến an ninh.'),
    ],
    thermostatTabs: ['Nhiệt độ', 'Độ ẩm', 'Đèn', 'Loa'],
    roomTemperature: 'Nhiệt độ phòng',
    roomHumidity: 'Độ ẩm phòng',
    lightBrightness: 'Độ sáng đèn',
    speakerVolume: 'Âm lượng loa',
    heating: 'Sưởi ấm',
    adjustTemperature: 'Chỉnh nhiệt độ',
    powerConsumption: 'Điện tiêu thụ',
    weekCaptions: ['Tuần 1, Tháng 7 2026', 'Tuần 2, Tháng 7 2026', 'Tuần 3, Tháng 7 2026'],
    dailyAverage: 'Trung bình ngày',
    peak: 'Cao nhất',
    dayLabels: ['T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'CN'],
  );

  static const en = AppStrings(
    start: 'Get started',
    welcomeTagline: 'Control your entire smart home with just one touch.',
    signInTitle: 'Sign in',
    email: 'Email',
    password: 'Password',
    keepSignedIn: 'Keep me signed in',
    forgotPassword: 'Forgot password?',
    orText: 'Or',
    noAccount: "Don't have an account?",
    signUp: 'Sign up',
    home: 'My Home',
    menu: 'Menu',
    overview: 'Overview',
    devices: 'Devices',
    schedules: 'Schedules',
    scenesTitle: 'Scenes',
    statistics: 'Statistics',
    settings: 'Settings',
    language: 'Language',
    languageName: 'English',
    logout: 'Log out',
    profile: 'Profile',
    notifications: 'Notifications',
    sounds: 'Sounds',
    version: 'Version',
    fullName: 'Full name',
    myHome: 'My home',
    roomsUnit: 'Rooms',
    saved: 'Saved',
    roomsSubtitle: 'Rooms',
    roomNames: ['Bedroom', 'Living room', 'Balcony', 'Bathroom', 'TV room', 'Kitchen'],
    deviceNames: ['Living room lamp', 'Smart plug', 'Air conditioner', 'Speaker'],
    active: 'Active',
    addDevice: 'Add device',
    deviceName: 'Device name',
    deviceType: 'Device type',
    add: 'Add',
    newDevice: 'New device',
    deviceOn: 'Power on',
    powerLevel: 'Power level',
    fridgeCompartment: 'Fridge compartment',
    freezerCompartment: 'Freezer',
    powerCool: 'Power cool',
    powerFreeze: 'Power freeze',
    iceMaker: 'Ice maker',
    ecoMode: 'Eco mode',
    doorAlert: 'Door open alert',
    volume: 'Volume',
    channel: 'Channel',
    inputSource: 'Input source',
    livingRoom: 'Living room',
    ceilingLight: 'Ceiling light',
    airConditioner: 'Air conditioner',
    speaker: 'Speaker',
    temperature: 'Temperature',
    livingRoomHint: 'Tap to toggle devices, drag the slider to set your target temperature.',
    livingRoomLamp: 'Living room lamp',
    lightOn: 'Light on',
    brightness: 'Brightness',
    lightColor: 'Light color',
    timer: 'Timer',
    nightMode: 'Night mode',
    autoByLight: 'Auto by ambient light',
    save: 'Save',
    cancel: 'Cancel',
    control: 'Control',
    floorLamp: 'Floor lamp',
    apply: 'Apply',
    reset: 'Reset',
    sceneItems: [
      ('Morning', 'Open curtains, soft lights, start the coffee.'),
      ('Coming home', 'Turn on living room lights and AC at 24°.'),
      ('Bedtime', 'Turn off all lights, lock doors, night lamp on.'),
      ('Away', 'Turn off devices, arm security sensors.'),
    ],
    thermostatTabs: ['Temperature', 'Humidity', 'Light', 'Speaker'],
    roomTemperature: 'Room temperature',
    roomHumidity: 'Room humidity',
    lightBrightness: 'Light brightness',
    speakerVolume: 'Speaker volume',
    heating: 'Heating',
    adjustTemperature: 'Adjust temperature',
    powerConsumption: 'Power consumption',
    weekCaptions: ['Week 1, July 2026', 'Week 2, July 2026', 'Week 3, July 2026'],
    dailyAverage: 'Daily average',
    peak: 'Peak',
    dayLabels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
  );
}
