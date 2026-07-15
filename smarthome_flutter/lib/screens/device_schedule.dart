import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// 5.5 — Điều khiển đèn: bật/tắt, độ sáng, màu ánh sáng, hẹn giờ
class DeviceScheduleView extends StatefulWidget {
  const DeviceScheduleView({super.key});

  @override
  State<DeviceScheduleView> createState() => _DeviceScheduleViewState();
}

class _DeviceScheduleViewState extends State<DeviceScheduleView> {
  bool isLightOn = true;
  double brightness = 0.7;
  int selectedColorIndex = 1; // chấm màu đang chọn
  bool nightMode = false;
  bool autoByLight = true;

  // 5 màu ánh sáng chọn nhanh
  static const lightColors = [Colors.red, AppColors.pinkAccent, Colors.yellow, Colors.green, Colors.blue];

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.livingRoomLamp, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: [
                CardView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 1. Bật đèn
                      Row(
                        children: [
                          Expanded(
                            child: Text(s.lightOn,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
                          ),
                          Switch.adaptive(
                            value: isLightOn,
                            activeTrackColor: AppColors.pinkAccent,
                            onChanged: (v) => setState(() => isLightOn = v),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // 2. Độ sáng
                      Text(s.brightness, style: const TextStyle(fontSize: 14, color: AppColors.textGrey)),
                      Row(
                        children: [
                          Expanded(
                            child: CupertinoSlider(
                              value: brightness,
                              activeColor: AppColors.pinkAccent,
                              onChanged: (v) => setState(() => brightness = v),
                            ),
                          ),
                          const Icon(Icons.wb_sunny_outlined, color: AppColors.pinkAccent),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // 3. Màu ánh sáng: chấm đang chọn có viền
                      Text(s.lightColor, style: const TextStyle(fontSize: 14, color: AppColors.textGrey)),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          for (var i = 0; i < lightColors.length; i++)
                            Padding(
                              padding: const EdgeInsets.only(right: 16),
                              child: GestureDetector(
                                onTap: () => setState(() => selectedColorIndex = i),
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: lightColors[i],
                                    border: selectedColorIndex == i
                                        ? Border.all(color: AppColors.indigoDeep, width: 2.5)
                                        : null,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      // 4. Nút hẹn giờ (kiểu PrimaryButton kèm icon đồng hồ)
                      PrimaryButton(title: s.timer, icon: Icons.access_time, onPressed: () {}),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // 2 toggle phụ trên nền gradient, chữ trắng
                _whiteToggle(s.nightMode, nightMode, (v) => setState(() => nightMode = v)),
                _whiteToggle(s.autoByLight, autoByLight, (v) => setState(() => autoByLight = v)),
              ],
            ),
          ),
          Row(
            children: [
              Expanded(child: PrimaryButton(title: s.save, onPressed: () {})),
              const SizedBox(width: 16),
              Expanded(
                  child:
                      SecondaryButton(title: s.cancel, onPressed: () => Navigator.of(context).pop())),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _whiteToggle(String label, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white)),
          ),
          Switch.adaptive(value: value, activeTrackColor: AppColors.pinkAccent, onChanged: onChanged),
        ],
      ),
    );
  }
}
