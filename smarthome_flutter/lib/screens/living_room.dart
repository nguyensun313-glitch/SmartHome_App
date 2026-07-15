import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// 5.7 — Điều khiển tổng hợp phòng khách: toggle thiết bị + slider nhiệt độ
class LivingRoomView extends StatefulWidget {
  const LivingRoomView({super.key});

  @override
  State<LivingRoomView> createState() => _LivingRoomViewState();
}

class _LivingRoomViewState extends State<LivingRoomView> {
  bool lamp = true;
  bool airConditioner = false;
  bool speaker = false;
  double temperature = 22; // °C, kéo slider đổi thật

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.livingRoom, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: [
                DeviceToggleCard(
                  name: s.ceilingLight,
                  icon: Icons.lightbulb_outline,
                  isOn: lamp,
                  onChanged: (v) => setState(() => lamp = v),
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: DeviceToggleCard(
                        name: s.airConditioner,
                        icon: Icons.ac_unit,
                        isOn: airConditioner,
                        onChanged: (v) => setState(() => airConditioner = v),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DeviceToggleCard(
                        name: s.speaker,
                        icon: Icons.music_note,
                        isOn: speaker,
                        onChanged: (v) => setState(() => speaker = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CardView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.temperature,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
                      const SizedBox(height: 14),
                      // Dải mốc nhiệt độ
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('14°', style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
                          Text('18°', style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
                          Text('22°', style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
                          Text('26°', style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
                          Text('30°', style: TextStyle(fontSize: 12, color: AppColors.textGrey)),
                        ],
                      ),
                      // Slider mảnh kiểu iOS
                      SizedBox(
                        width: double.infinity,
                        child: CupertinoSlider(
                          value: temperature,
                          min: 14,
                          max: 30,
                          activeColor: AppColors.pinkAccent,
                          onChanged: (v) => setState(() => temperature = v),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(s.livingRoomHint,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14, color: AppColors.textGrey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
