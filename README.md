# 🏠 Smart Home App

Ứng dụng mô phỏng điều khiển nhà thông minh — **13 màn hình**, tông màu **indigo + hồng magenta**, hỗ trợ **song ngữ Việt/Anh**. Giai đoạn này dùng dữ liệu mock (state cục bộ), chưa nối backend.

Repo chứa **2 phiên bản cùng giao diện & chức năng**:

| Phiên bản | Ngôn ngữ | Thư mục | Ghi chú |
|---|---|---|---|
| **Flutter (chính — theo đề bài)** | Dart | `smarthome_flutter/` | Chạy được iOS + Android |
| Swift (tham chiếu) | Swift + SwiftUI | `SmartHome/` + `project.yml` | Chỉ iOS 17+ |

Bundle ID: `com.vuhaian.smarthomeFlutter` (Flutter iOS) · `com.vuhaian.smarthome_flutter` (Android) · `com.vuhaian.smarthome` (Swift).

---

## 1. Cấu trúc thư mục

```
SmartHome/
├── README.md                     ← file này
├── SMARTHOME_iOS_BUILD_SPEC.md   ← spec gốc của dự án
├── AdobeStock_299308694.jpeg     ← ảnh UI kit thiết kế gốc
├── smarthome_flutter_tour.mp4    ← video demo tự động lướt qua toàn bộ màn hình
│
├── smarthome_flutter/            ← ⭐ BẢN FLUTTER (Dart)
│   ├── lib/
│   │   ├── main.dart             ← entry: auth flow + bottom nav 5 tab
│   │   ├── theme.dart            ← design tokens (màu, bo góc, gradient)
│   │   ├── l10n.dart             ← song ngữ Việt/Anh + LanguageController
│   │   ├── models.dart           ← model Room, Device
│   │   ├── widgets.dart          ← 7 component dùng chung (nút, card, mặt số...)
│   │   └── screens/              ← 13 màn hình
│   ├── test/widget_test.dart     ← 8 widget test
│   └── integration_test/app_test.dart ← tour tự động chạy trên Simulator
│
├── SmartHome/                    ← bản Swift (SwiftUI) — cấu trúc tương tự
├── SmartHomeUITests/             ← 6 UI test (XCUITest) cho bản Swift
├── SmartHome.xcodeproj           ← sinh tự động bởi XcodeGen, KHÔNG sửa tay
└── project.yml                   ← cấu hình XcodeGen cho bản Swift
```

---

## 2. Yêu cầu môi trường

- macOS + **Xcode** (kèm iOS Simulator)
- **Flutter SDK** ≥ 3.4 (`brew install --cask flutter` hoặc tải từ flutter.dev)
- Riêng bản Swift: **XcodeGen** (`brew install xcodegen`)

Kiểm tra nhanh: `flutter doctor`

---

## 3. Chạy bản Flutter (chính)

```bash
cd smarthome_flutter
flutter pub get                   # tải dependencies (lần đầu)
flutter run                       # chạy lên Simulator/thiết bị đang mở
```

Chưa có Simulator nào mở? Liệt kê và mở trước:
```bash
xcrun simctl list devices available   # xem danh sách
open -a Simulator                     # mở Simulator
```

**Chạy test:**
```bash
flutter test                                      # 8 widget test (~2 giây)
flutter test integration_test/app_test.dart -d <tên-simulator>
# ↑ tour tự động lướt qua TOÀN BỘ 13 màn ngay trên Simulator (~50 giây)
```

**Build Android** (khi cần): `flutter build apk`

---

## 4. Chạy bản Swift (tham chiếu)

```bash
xcodegen generate     # sinh SmartHome.xcodeproj từ project.yml
open SmartHome.xcodeproj   # mở Xcode, chọn Simulator, bấm Run
```

Hoặc bằng dòng lệnh:
```bash
xcodebuild -scheme SmartHome -destination 'generic/platform=iOS Simulator' build
xcodebuild test -scheme SmartHome -destination 'platform=iOS Simulator,name=iPhone 17'
```

> ⚠️ Mỗi khi thêm file `.swift` mới phải chạy lại `xcodegen generate` trước khi build.

---

## 5. Hướng dẫn sử dụng app

### Đăng nhập
- Màn **Welcome**: bấm nút tròn **EN/VI** góc phải để đổi ngôn ngữ ngay tại đây.
- Bấm **BẮT ĐẦU** → màn Đăng nhập (có mũi tên `‹` quay lại). Đây là bản mock nên **không cần nhập gì**, bấm **ĐĂNG NHẬP** là vào app.

### 5 tab chính (thanh dưới màn hình)
| Tab | Icon | Nội dung |
|---|---|---|
| Nhà | 🏠 | Lưới 6 phòng — bấm phòng bất kỳ → màn điều khiển Phòng khách (toggle đèn/điều hòa/loa + slider nhiệt độ) |
| Thiết bị | ▦ | 4 thiết bị — **mỗi dòng mở một màn điều khiển riêng** (xem bảng dưới) |
| Thống kê | 📊 | Biểu đồ điện tiêu thụ — **lướt ngang** để xem 3 tuần, chấm phân trang chạy theo |
| Menu | ⚙️ | Tổng quan / Thiết bị / Lịch hẹn giờ / Kịch bản / Thống kê / Cài đặt / **Ngôn ngữ** / Đăng xuất — mọi dòng đều hoạt động |
| Hồ sơ | 👤 | Sửa **Họ tên + Email** rồi bấm LƯU (lưu bền vững, tắt app vẫn còn) · thống kê nhà · Đăng xuất |

### Các màn điều khiển (mở từ tab Thiết bị)
| Thiết bị | Màn mở ra | Thao tác thử |
|---|---|---|
| Đèn phòng khách | Điều khiển đèn | Bật/tắt, kéo độ sáng, chọn 1 trong 5 màu ánh sáng, Hẹn giờ |
| Ổ cắm thông minh | 2 thanh trượt **dọc** | Kéo lên xuống — % đổi theo; Đặt lại về 67%/36% |
| Điều hòa | Vòng tròn 22.4°C | **Kéo chấm hồng trượt quanh vành** — nhiệt độ đổi theo ngón tay (16–30°C) |
| Loa nhạc | Mặt số tròn | Bấm **+/−**; chuyển 4 tab **Nhiệt độ / Độ ẩm / Đèn / Loa** — mỗi tab một mặt số riêng |

### Đổi ngôn ngữ
3 chỗ: nút **EN/VI** ở Welcome · dòng **Ngôn ngữ** trong Menu · dòng **Language** trong Cài đặt. Đổi là toàn app cập nhật **tức thì**, lựa chọn được ghi nhớ cho lần mở sau.

---

## 6. Kiến trúc & quy ước code

- **Design tokens** khóa theo spec (`theme.dart` / `Theme/AppColors.swift`): indigo `#3B3E9E→#2A2C7C`, hồng `#EC1E79`, bo góc card 16–20 / nút 12 / ô nhập 10.
- **Song ngữ**: mọi chữ hiển thị đi qua `AppStrings` (vi/en) — không hardcode chuỗi trong màn hình. Muốn thêm ngôn ngữ mới chỉ cần thêm 1 bộ `AppStrings`.
- **View/Widget stateless nhất có thể**: màn hình nhận data + callback từ ngoài (`onBack`, `onLogout`, `onSwitchTab`…), không gọi API trong View. Khi nối backend thật: thêm tầng service riêng.
- **Lưu trữ**: ngôn ngữ + hồ sơ lưu bằng `SharedPreferences` (Flutter) / `UserDefaults` (Swift).
- Chỗ khó hiểu (vẽ Canvas, tính góc handle, xoay slider dọc) đều có **comment tiếng Việt** ngay tại code.

## 7. Test

| Bản | Lệnh | Nội dung |
|---|---|---|
| Flutter | `flutter test` | 8 widget test: luồng chính, 13 màn, kéo vòng tròn, lướt thống kê, menu, ngôn ngữ, hồ sơ, nút back |
| Flutter | `flutter test integration_test/app_test.dart -d <sim>` | Tour E2E chạy thật trên Simulator |
| Swift | `xcodebuild test -scheme SmartHome -destination 'platform=iOS Simulator,name=iPhone 17'` | 6 UI test XCUITest tương đương |

Video demo có sẵn: `smarthome_flutter_tour.mp4`.
