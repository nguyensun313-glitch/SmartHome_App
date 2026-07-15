import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smarthome_flutter/main.dart';

// Tour toàn bộ màn hình chạy THẬT trên Simulator, dừng ngắn mỗi màn để xem
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Tour toàn bộ 13 màn', (tester) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app.language', 'vi');
    await tester.pumpWidget(SmartHomeApp(prefs: prefs));
    await tester.pumpAndSettle();

    Future<void> pause([int ms = 1000]) async {
      await tester.pump();
      await Future<void>.delayed(Duration(milliseconds: ms));
      await tester.pump();
    }

    Future<void> tapText(String text) async {
      await tester.tap(find.text(text).first);
      await tester.pumpAndSettle();
      await pause(900);
    }

    Future<void> goBack() async {
      await tester.tap(find.byKey(const Key('screenHeaderBack')));
      await tester.pumpAndSettle();
      await pause(500);
    }

    Future<void> goTab(IconData icon) async {
      await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.byIcon(icon)));
      await tester.pumpAndSettle();
      await pause(900);
    }

    // 1. Welcome: thử đổi ngôn ngữ EN rồi về VI
    await pause(1200);
    await tester.tap(find.byKey(const Key('languageToggle')));
    await tester.pumpAndSettle();
    await pause(900);
    await tester.tap(find.byKey(const Key('languageToggle')));
    await tester.pumpAndSettle();
    await pause(700);

    // 2. Đăng nhập — diễn thử nút back mới: vào rồi quay lại Welcome, vào lại
    await tapText('BẮT ĐẦU');
    await pause(400);
    await tester.tap(find.byKey(const Key('signInBack')));
    await tester.pumpAndSettle();
    await pause(700);
    await tapText('BẮT ĐẦU');
    await pause(400);
    await tapText('ĐĂNG NHẬP');

    // 3. Các phòng -> Phòng khách: gạt toggle, kéo slider
    await tapText('Phòng ngủ');
    final switches = find.byType(Switch);
    await tester.tap(switches.at(1));
    await tester.pumpAndSettle();
    await pause(500);
    await tester.tap(switches.at(2));
    await tester.pumpAndSettle();
    await pause(500);
    await tester.drag(find.byType(CupertinoSlider), const Offset(80, 0));
    await tester.pumpAndSettle();
    await pause(800);
    await goBack();

    // 4. Tab Thiết bị: đi đủ 4 màn điều khiển
    await goTab(Icons.grid_view);

    await tapText('Đèn phòng khách'); // điều khiển đèn
    await tester.drag(find.byType(CupertinoSlider).first, const Offset(60, 0));
    await tester.pumpAndSettle();
    await pause(700);
    await goBack();

    await tapText('Ổ cắm thông minh'); // 2 slider dọc
    await tester.drag(find.byType(CupertinoSlider).first, const Offset(0, -50));
    await tester.pumpAndSettle();
    await pause(900);
    await goBack();

    await tapText('Điều hòa'); // vòng tròn khí hậu: kéo chấm hồng dọc theo vành
    final center = tester.getCenter(find.textContaining('°C').first);
    final gesture = await tester.startGesture(center + const Offset(-118, 0)); // góc 180°
    await tester.pump();
    for (var i = 1; i <= 12; i++) {
      // đi từ 180° lên đỉnh vòng (270° theo tọa độ màn hình, +y hướng xuống)
      final rad = (180 + i * 8) * math.pi / 180;
      await gesture.moveTo(center + Offset(118 * math.cos(rad), 118 * math.sin(rad)));
      await tester.pump();
      await Future<void>.delayed(const Duration(milliseconds: 60));
    }
    await gesture.up();
    await tester.pumpAndSettle();
    await pause(900);
    await goBack();

    await tapText('Loa nhạc'); // mặt số: +/- và chuyển tab
    await tester.tap(find.byKey(const Key('dialPlus')));
    await tester.pumpAndSettle();
    await pause(400);
    await tester.tap(find.byKey(const Key('dialPlus')));
    await tester.pumpAndSettle();
    await pause(600);
    await tapText('Độ ẩm');
    await tapText('Đèn');
    await goBack();

    // 5. Thống kê: lướt 3 trang tháng
    await goTab(Icons.bar_chart);
    await tester.drag(find.byType(PageView), const Offset(-300, 0));
    await tester.pumpAndSettle();
    await pause(900);
    await tester.drag(find.byType(PageView), const Offset(-300, 0));
    await tester.pumpAndSettle();
    await pause(900);

    // 6. Menu: Kịch bản + Cài đặt
    await goTab(Icons.settings_outlined);
    await tapText('Kịch bản');
    await goBack();
    await tapText('Cài đặt');
    await goBack();

    // 7. Hồ sơ rồi đăng xuất
    await goTab(Icons.person_outline);
    await pause(1000);
    await tester.ensureVisible(find.text('ĐĂNG XUẤT'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ĐĂNG XUẤT'));
    await tester.pumpAndSettle();
    await pause(1200);

    expect(find.text('BẮT ĐẦU'), findsOneWidget);
  });
}
