import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// 5.8 — Mặt số tròn: 4 tab đổi nội dung dial (Nhiệt độ/Độ ẩm/Đèn/Loa)
class ThermostatView extends StatefulWidget {
  const ThermostatView({super.key});

  @override
  State<ThermostatView> createState() => _ThermostatViewState();
}

class _ThermostatViewState extends State<ThermostatView> {
  int temp = 27;
  int humidity = 45; // %
  int lightLevel = 70; // %
  int volume = 30; // %
  int selectedTab = 0; // mapping state: 0 Nhiệt độ, 1 Độ ẩm, 2 Đèn, 3 Loa

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;

    // Mỗi tab một dial: (giá trị, min, max, đơn vị, nhãn, tăng, giảm)
    final dial = switch (selectedTab) {
      0 => CircularDial(
          value: temp,
          caption: s.roomTemperature,
          onIncrease: () => setState(() => temp = temp < 30 ? temp + 1 : temp),
          onDecrease: () => setState(() => temp = temp > 10 ? temp - 1 : temp),
        ),
      1 => CircularDial(
          value: humidity,
          minValue: 0,
          maxValue: 100,
          unit: '%',
          caption: s.roomHumidity,
          onIncrease: () => setState(() => humidity = (humidity + 5).clamp(0, 100)),
          onDecrease: () => setState(() => humidity = (humidity - 5).clamp(0, 100)),
        ),
      2 => CircularDial(
          value: lightLevel,
          minValue: 0,
          maxValue: 100,
          unit: '%',
          caption: s.lightBrightness,
          onIncrease: () => setState(() => lightLevel = (lightLevel + 5).clamp(0, 100)),
          onDecrease: () => setState(() => lightLevel = (lightLevel - 5).clamp(0, 100)),
        ),
      _ => CircularDial(
          value: volume,
          minValue: 0,
          maxValue: 100,
          unit: '%',
          caption: s.speakerVolume,
          onIncrease: () => setState(() => volume = (volume + 5).clamp(0, 100)),
          onDecrease: () => setState(() => volume = (volume - 5).clamp(0, 100)),
        ),
    };

    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.livingRoom, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 24),
          // Hàng tab chữ, tab chọn có chấm hồng dưới chân (cuộn ngang nếu chật)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
              for (var i = 0; i < s.thermostatTabs.length; i++)
                Padding(
                  padding: const EdgeInsets.only(right: 22),
                  child: GestureDetector(
                    onTap: () => setState(() => selectedTab = i),
                    child: Column(
                      children: [
                        Text(s.thermostatTabs[i],
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: selectedTab == i ? FontWeight.bold : FontWeight.normal,
                              color: Colors.white.withValues(alpha: selectedTab == i ? 1 : 0.6),
                            )),
                        const SizedBox(height: 6),
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: selectedTab == i ? AppColors.pinkAccent : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          CardView(
            child: Column(
              children: [
                dial,
                const SizedBox(height: 20),
                // 3 nút tròn: độ ẩm / nguồn (nổi bật hồng) / hẹn giờ
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _roundButton(Icons.water_drop_outlined, false),
                    const SizedBox(width: 24),
                    _roundButton(Icons.power_settings_new, true),
                    const SizedBox(width: 24),
                    _roundButton(Icons.access_time, false),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // 3 chấm phân trang
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < 3; i++)
                Container(
                  width: 7,
                  height: 7,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i == 0 ? AppColors.pinkAccent : Colors.white.withValues(alpha: 0.4),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _roundButton(IconData icon, bool highlighted) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: highlighted ? AppColors.pinkAccent : Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 6, offset: const Offset(0, 3)),
        ],
      ),
      child: Icon(icon, size: 20, color: highlighted ? Colors.white : AppColors.textGrey),
    );
  }
}
