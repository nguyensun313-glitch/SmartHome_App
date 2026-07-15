import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smarthome_flutter/main.dart';

// Bộ test tương đương SmartHomeFlowTests bên Swift:
// luồng chính, 13 màn, đổi ngôn ngữ, menu, hồ sơ, kéo vòng tròn khí hậu

Future<void> pumpApp(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({'app.language': 'vi'});
  final prefs = await SharedPreferences.getInstance();
  // Kích thước màn iPhone 17 (logical 402x874) để layout không tràn
  tester.view.physicalSize = const Size(1206, 2622);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(SmartHomeApp(prefs: prefs));
  await tester.pumpAndSettle();
}

Future<void> signIn(WidgetTester tester) async {
  await pumpApp(tester);
  await tester.tap(find.text('BẮT ĐẦU'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('ĐĂNG NHẬP'));
  await tester.pumpAndSettle();
}

Future<void> goBack(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('screenHeaderBack')));
  await tester.pumpAndSettle();
}

Future<void> goTab(WidgetTester tester, IconData icon) async {
  await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.byIcon(icon)));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Luồng chính: welcome -> đăng nhập -> tabs -> push/pop + toggle', (tester) async {
    await signIn(tester);
    expect(find.text('Các phòng'), findsOneWidget);

    // Bấm ô Phòng ngủ -> push màn Phòng khách
    await tester.tap(find.text('Phòng ngủ'));
    await tester.pumpAndSettle();
    expect(find.text('Đèn trần'), findsOneWidget);

    // Toggle Đèn trần đổi state thật
    final firstSwitch = find.byType(Switch).first;
    final before = tester.widget<Switch>(firstSwitch).value;
    await tester.tap(firstSwitch);
    await tester.pumpAndSettle();
    expect(tester.widget<Switch>(firstSwitch).value, isNot(before));

    // Pop về bằng nút back của ScreenHeader
    await goBack(tester);
    expect(find.text('Các phòng'), findsOneWidget);

    // Chuyển qua từng tab còn lại
    await goTab(tester, Icons.grid_view);
    expect(find.text('THÊM THIẾT BỊ'), findsOneWidget);
    await goTab(tester, Icons.bar_chart);
    expect(find.text('Điện tiêu thụ'), findsOneWidget);
    await goTab(tester, Icons.settings_outlined);
    expect(find.text('Menu'), findsOneWidget);
    await goTab(tester, Icons.person_outline);
    expect(find.text('Nhà của tôi'), findsOneWidget);
  });

  testWidgets('Thiết bị -> đủ 4 màn điều khiển + dial đổi tab', (tester) async {
    await signIn(tester);
    await goTab(tester, Icons.grid_view);

    // Đèn phòng khách -> màn điều khiển đèn
    await tester.tap(find.text('Đèn phòng khách'));
    await tester.pumpAndSettle();
    expect(find.text('Bật đèn'), findsOneWidget);
    await goBack(tester);

    // Ổ cắm thông minh -> 2 thanh trượt dọc (67% mặc định)
    await tester.tap(find.text('Ổ cắm thông minh'));
    await tester.pumpAndSettle();
    expect(find.text('67%'), findsOneWidget);
    await goBack(tester);

    // Điều hòa -> vòng tròn khí hậu 22.4°C
    await tester.tap(find.text('Điều hòa'));
    await tester.pumpAndSettle();
    expect(find.text('22.4°C'), findsOneWidget);
    await goBack(tester);

    // Loa nhạc -> mặt số 27°, bấm +/- và chuyển tab Độ ẩm
    await tester.tap(find.text('Loa nhạc'));
    await tester.pumpAndSettle();
    expect(find.text('27°'), findsOneWidget);
    await tester.tap(find.byKey(const Key('dialPlus')));
    await tester.pumpAndSettle();
    expect(find.text('28°'), findsOneWidget);
    await tester.tap(find.byKey(const Key('dialMinus')));
    await tester.pumpAndSettle();
    expect(find.text('27°'), findsOneWidget);
    await tester.tap(find.text('Độ ẩm'));
    await tester.pumpAndSettle();
    expect(find.text('45%'), findsOneWidget);
    await tester.tap(find.byKey(const Key('dialPlus')));
    await tester.pumpAndSettle();
    expect(find.text('50%'), findsOneWidget);
  });

  testWidgets('Kéo chấm hồng trên vòng tròn khí hậu đổi nhiệt độ', (tester) async {
    await signIn(tester);
    await goTab(tester, Icons.grid_view);
    await tester.tap(find.text('Điều hòa'));
    await tester.pumpAndSettle();
    expect(find.text('22.4°C'), findsOneWidget);

    // Chạm vào điểm giữa-trái của vành (góc 180°) -> ratio 45/270 -> 18.3°C
    final center = tester.getCenter(find.text('22.4°C'));
    final gesture = await tester.startGesture(center + const Offset(-118, 0));
    await tester.pump();
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.text('18.3°C'), findsOneWidget);
  });

  testWidgets('Thống kê: lướt trái đổi trang tuần', (tester) async {
    await signIn(tester);
    await goTab(tester, Icons.bar_chart);
    expect(find.text('Tuần 1, Tháng 7 2026'), findsOneWidget);
    await tester.drag(find.byType(PageView), const Offset(-400, 0));
    await tester.pumpAndSettle();
    expect(find.text('Tuần 2, Tháng 7 2026'), findsOneWidget);
  });

  testWidgets('Thêm thiết bị mới vào danh sách', (tester) async {
    await signIn(tester);
    await goTab(tester, Icons.grid_view);

    // Mở sheet thêm thiết bị
    await tester.tap(find.text('THÊM THIẾT BỊ'));
    await tester.pumpAndSettle();
    expect(find.text('Tên thiết bị'), findsWidgets);

    // Nhập tên + chọn loại TV rồi bấm Thêm
    await tester.enterText(find.byKey(const Key('newDeviceName')), 'Đèn ban công');
    await tester.tap(find.byIcon(Icons.tv).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('THÊM'));
    await tester.pumpAndSettle();

    // Thiết bị mới xuất hiện trong danh sách với 0%
    expect(find.text('Đèn ban công'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);

    // Lưu bền vững: đã ghi xuống SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('devices.added'), contains('Đèn ban công'));

    // "Khởi động lại" app với cùng prefs -> thiết bị vẫn còn
    // (UniqueKey ép Flutter tạo state mới thay vì tái dùng state cũ)
    await tester.pumpWidget(SmartHomeApp(key: UniqueKey(), prefs: prefs));
    await tester.pumpAndSettle();
    await tester.tap(find.text('BẮT ĐẦU'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ĐĂNG NHẬP'));
    await tester.pumpAndSettle();
    await goTab(tester, Icons.grid_view);
    expect(find.text('Đèn ban công'), findsOneWidget);
  });

  testWidgets('Tủ lạnh: màn điều khiển riêng (ngăn mát/đông, chế độ)', (tester) async {
    await signIn(tester);
    await goTab(tester, Icons.grid_view);

    // Thêm thiết bị loại tủ lạnh
    await tester.tap(find.text('THÊM THIẾT BỊ'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('newDeviceName')), 'Tủ lạnh bếp');
    await tester.tap(find.byIcon(Icons.kitchen).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('THÊM'));
    await tester.pumpAndSettle();

    // Bấm vào -> màn tủ lạnh đúng tên, đủ điều khiển, không phải màn Loa
    await tester.tap(find.text('Tủ lạnh bếp'));
    await tester.pumpAndSettle();
    expect(find.text('Tủ lạnh bếp'), findsOneWidget); // tiêu đề màn
    expect(find.text('Ngăn mát'), findsOneWidget);
    expect(find.text('Ngăn đông'), findsOneWidget);
    expect(find.text('Làm lạnh nhanh'), findsOneWidget);
    expect(find.text('Âm lượng loa'), findsNothing); // không còn nhầm sang màn Loa

    // Kéo nhiệt độ ngăn mát: 4°C -> giá trị khác
    await tester.drag(find.byType(CupertinoSlider).first, const Offset(80, 0));
    await tester.pumpAndSettle();
    expect(find.text('4°C'), findsNothing);

    // Bật chế độ Làm lạnh nhanh
    final coolSwitch = find.byType(Switch).first;
    expect(tester.widget<Switch>(coolSwitch).value, isFalse);
    await tester.tap(coolSwitch);
    await tester.pumpAndSettle();
    expect(tester.widget<Switch>(coolSwitch).value, isTrue);
  });

  testWidgets('TV: remote nguồn / âm lượng / kênh / nguồn vào', (tester) async {
    await signIn(tester);
    await goTab(tester, Icons.grid_view);

    // Thêm thiết bị loại TV
    await tester.tap(find.text('THÊM THIẾT BỊ'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('newDeviceName')), 'TV phòng khách');
    await tester.tap(find.byIcon(Icons.tv).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('THÊM'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('TV phòng khách'));
    await tester.pumpAndSettle();
    expect(find.text('TV phòng khách'), findsOneWidget);
    expect(find.text('Âm lượng'), findsOneWidget);

    // Kênh: 12 -> bấm + thành 13
    expect(find.text('12'), findsOneWidget);
    await tester.tap(find.byKey(const Key('channelUp')));
    await tester.pumpAndSettle();
    expect(find.text('13'), findsOneWidget);

    // Tắt tiếng -> hiển thị 0%
    await tester.tap(find.byKey(const Key('tvMute')));
    await tester.pumpAndSettle();
    expect(find.text('0%'), findsOneWidget);

    // Chọn nguồn vào Netflix
    await tester.tap(find.text('Netflix'));
    await tester.pumpAndSettle();

    // Tắt nguồn TV -> bấm kênh + không ăn nữa (điều khiển bị khóa)
    await tester.tap(find.byKey(const Key('tvPower')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('channelUp')), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.text('13'), findsOneWidget); // vẫn 13, không tăng
  });

  testWidgets('Điều hòa: quick-action bật tắt + bảng chỉnh nhiệt độ', (tester) async {
    await signIn(tester);
    await goTab(tester, Icons.grid_view);
    await tester.tap(find.text('Điều hòa'));
    await tester.pumpAndSettle();

    // Nút quick-action 0 (đèn) đang tắt -> bấm phải chuyển sang bật (nền hồng)
    Container quickBox() => tester.widget<Container>(
        find.descendant(of: find.byKey(const Key('quickAction0')), matching: find.byType(Container)));
    final beforeColor = (quickBox().decoration as BoxDecoration).color;
    await tester.tap(find.byKey(const Key('quickAction0')));
    await tester.pumpAndSettle();
    final afterColor = (quickBox().decoration as BoxDecoration).color;
    expect(afterColor, isNot(beforeColor), reason: 'Quick-action không đổi trạng thái');

    // "Chỉnh nhiệt độ" mở sheet slider, kéo đổi nhiệt độ thật
    await tester.tap(find.text('CHỈNH NHIỆT ĐỘ'));
    await tester.pumpAndSettle();
    expect(find.text('Chỉnh nhiệt độ'), findsOneWidget);
    await tester.drag(find.byType(CupertinoSlider), const Offset(60, 0));
    await tester.pumpAndSettle();
    // Nhiệt độ khác 22.4 xuất hiện (cả sheet lẫn vòng tròn phía sau)
    expect(find.text('22.4°C'), findsNothing);
  });

  testWidgets('Menu: Cài đặt / nhảy tab / Đăng xuất', (tester) async {
    await signIn(tester);
    await goTab(tester, Icons.settings_outlined);

    // Cài đặt -> push màn Settings
    await tester.tap(find.text('Cài đặt'));
    await tester.pumpAndSettle();
    expect(find.text('Thông báo'), findsOneWidget);
    await goBack(tester);

    // Tổng quan -> tab Nhà
    await tester.tap(find.text('Tổng quan'));
    await tester.pumpAndSettle();
    expect(find.text('Các phòng'), findsOneWidget);

    // Thống kê -> tab Thống kê
    await goTab(tester, Icons.settings_outlined);
    await tester.tap(find.text('Thống kê'));
    await tester.pumpAndSettle();
    expect(find.text('Điện tiêu thụ'), findsOneWidget);

    // Đăng xuất -> về Welcome
    await goTab(tester, Icons.settings_outlined);
    await tester.tap(find.text('Đăng xuất'));
    await tester.pumpAndSettle();
    expect(find.text('BẮT ĐẦU'), findsOneWidget);
  });

  testWidgets('Màn Đăng nhập có nút back quay về Welcome', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('BẮT ĐẦU'));
    await tester.pumpAndSettle();
    expect(find.text('ĐĂNG NHẬP'), findsOneWidget);
    await tester.tap(find.byKey(const Key('signInBack')));
    await tester.pumpAndSettle();
    expect(find.text('BẮT ĐẦU'), findsOneWidget);
  });

  testWidgets('Đổi ngôn ngữ Việt <-> Anh', (tester) async {
    await pumpApp(tester);
    expect(find.text('BẮT ĐẦU'), findsOneWidget);

    // Nút EN/VI ở màn Welcome
    await tester.tap(find.byKey(const Key('languageToggle')));
    await tester.pumpAndSettle();
    expect(find.text('GET STARTED'), findsOneWidget);

    // Vào app bằng tiếng Anh, đổi lại từ Menu
    await tester.tap(find.text('GET STARTED'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SIGN IN'));
    await tester.pumpAndSettle();
    await goTab(tester, Icons.settings_outlined);
    expect(find.text('Log out'), findsOneWidget);
    await tester.tap(find.byKey(const Key('languageRow')));
    await tester.pumpAndSettle();
    expect(find.text('Đăng xuất'), findsOneWidget);
  });

  testWidgets('Hồ sơ: sửa tên, lưu bền vững, đăng xuất', (tester) async {
    await signIn(tester);
    await goTab(tester, Icons.person_outline);
    expect(find.text('Nhà của tôi'), findsOneWidget);

    // Sửa tên và lưu
    await tester.enterText(find.byKey(const Key('nameField')), 'Test User');
    await tester.ensureVisible(find.text('LƯU'));
    await tester.tap(find.text('LƯU'));
    await tester.pumpAndSettle();
    expect(find.text('Đã lưu'), findsOneWidget);
    expect(find.text('Test User'), findsWidgets); // tên trên avatar đã cập nhật

    // Giá trị đã ghi thật vào SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('profile.name'), 'Test User');

    // Đăng xuất từ Hồ sơ
    await tester.ensureVisible(find.text('ĐĂNG XUẤT'));
    await tester.tap(find.text('ĐĂNG XUẤT'));
    await tester.pumpAndSettle();
    expect(find.text('BẮT ĐẦU'), findsOneWidget);
  });
}
