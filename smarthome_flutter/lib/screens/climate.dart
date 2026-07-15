import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// 5.11 — Vòng tròn khí hậu 22.4°C với handle hồng KÉO ĐƯỢC quanh vành
class ClimateView extends StatefulWidget {
  const ClimateView({super.key});

  @override
  State<ClimateView> createState() => _ClimateViewState();
}

class _ClimateViewState extends State<ClimateView> {
  double temperature = 22.4;
  bool isHeating = false;
  // Các quick-action đang bật (mapping index -> đèn/nhạc/lạnh/điện)
  final Set<int> _activeQuick = {2}; // mặc định bật chế độ lạnh

  static const minTemp = 16.0;
  static const maxTemp = 30.0;
  // Cung tròn: bắt đầu 135°, quét 270° (hở phía dưới)
  static const startAngle = 135.0;
  static const sweep = 270.0;
  static const circleSize = 260.0;

  // Kéo chấm hồng: điểm chạm -> góc atan2 -> chuẩn hóa theo startAngle -> nhiệt độ
  void _onDrag(Offset localPos) {
    const center = Offset(circleSize / 2, circleSize / 2);
    final dx = localPos.dx - center.dx;
    final dy = localPos.dy - center.dy;
    var deg = math.atan2(dy, dx) * 180 / math.pi; // (-180, 180]
    if (deg < 0) deg += 360; // [0, 360)
    var delta = deg - startAngle;
    if (delta < 0) delta += 360; // độ lệch so với đầu cung
    if (delta > sweep) return; // chạm vào khoảng hở -> bỏ qua
    final ratio = delta / sweep;
    setState(() {
      // Làm tròn 1 chữ số thập phân như thiết kế (22.4°C)
      temperature = ((minTemp + (maxTemp - minTemp) * ratio) * 10).roundToDouble() / 10;
    });
  }

  // Bảng chỉnh nhiệt độ bằng slider, đồng bộ realtime với vòng tròn phía sau
  void _showAdjustSheet(AppStrings s) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(s.adjustTemperature,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.indigoDeep)),
              const SizedBox(height: 12),
              Text('${temperature.toStringAsFixed(1)}°C',
                  style: const TextStyle(
                      fontSize: 40, fontWeight: FontWeight.bold, color: AppColors.pinkAccent)),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: CupertinoSlider(
                  value: temperature,
                  min: minTemp,
                  max: maxTemp,
                  activeColor: AppColors.pinkAccent,
                  onChanged: (v) {
                    final rounded = (v * 10).roundToDouble() / 10;
                    setSheetState(() {}); // cập nhật số trong sheet
                    setState(() => temperature = rounded); // vòng tròn phía sau chạy theo
                  },
                ),
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('16°C', style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
                  Text('30°C', style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.airConditioner, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 28),
          // 4 nút tròn quick-action: bấm bật/tắt, nút đang bật tô hồng
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (final (i, icon)
                  in [Icons.lightbulb_outline, Icons.music_note, Icons.ac_unit, Icons.bolt].indexed)
                GestureDetector(
                  key: Key('quickAction$i'),
                  onTap: () => setState(() {
                    // mapping state: có trong set = đang bật
                    if (!_activeQuick.remove(i)) _activeQuick.add(i);
                  }),
                  child: Container(
                    width: 50,
                    height: 50,
                    margin: const EdgeInsets.symmetric(horizontal: 9),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _activeQuick.contains(i)
                          ? AppColors.pinkAccent
                          : Colors.white.withValues(alpha: 0.1),
                      border: Border.all(
                        color: _activeQuick.contains(i)
                            ? AppColors.pinkAccent
                            : Colors.white.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Icon(icon, size: 20, color: Colors.white),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 28),
          // Vòng tròn lớn: arc trắng mảnh + chấm hồng, kéo để chỉnh nhiệt độ
          GestureDetector(
            onPanDown: (d) => _onDrag(d.localPosition),
            onPanUpdate: (d) => _onDrag(d.localPosition),
            child: SizedBox(
              width: circleSize,
              height: circleSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: const Size(circleSize, circleSize),
                    painter: _ClimatePainter(
                      ratio: (temperature - minTemp) / (maxTemp - minTemp),
                    ),
                  ),
                  Text('${temperature.toStringAsFixed(1)}°C',
                      style: const TextStyle(
                          fontSize: 46, fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),
          // Hàng "Sưởi ấm" chữ trắng trên nền tối + Switch
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.heating,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                      Text('18°C',
                          style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.7))),
                    ],
                  ),
                ),
                Switch.adaptive(
                  value: isHeating,
                  activeTrackColor: AppColors.pinkAccent,
                  onChanged: (v) => setState(() => isHeating = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SecondaryButton(title: s.adjustTemperature, onPressed: () => _showAdjustSheet(s)),
        ],
      ),
    );
  }
}

class _ClimatePainter extends CustomPainter {
  _ClimatePainter({required this.ratio});

  final double ratio;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 12;

    // Vẽ cung tròn nền: từ startAngle quét sweep độ
    final arcPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      _ClimateViewState.startAngle * math.pi / 180,
      _ClimateViewState.sweep * math.pi / 180,
      false,
      arcPaint,
    );

    // Handle theo góc: angle = startAngle + sweep * ratio
    // điểm chấm = center + R * (cos(angle), sin(angle))
    final angle = (_ClimateViewState.startAngle + _ClimateViewState.sweep * ratio) * math.pi / 180;
    final handleCenter =
        Offset(center.dx + radius * math.cos(angle), center.dy + radius * math.sin(angle));
    canvas.drawCircle(handleCenter, 10, Paint()..color = AppColors.pinkAccent);
  }

  @override
  bool shouldRepaint(_ClimatePainter oldDelegate) => oldDelegate.ratio != ratio;
}
