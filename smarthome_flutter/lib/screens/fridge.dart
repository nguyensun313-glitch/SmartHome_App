import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// Màn điều khiển TỦ LẠNH từ xa (theo mô hình LG ThinQ / SmartThings):
/// nhiệt độ ngăn mát + ngăn đông, làm lạnh/đông nhanh, làm đá, eco, cảnh báo cửa
class FridgeView extends StatefulWidget {
  const FridgeView({super.key, required this.name});

  final String name;

  @override
  State<FridgeView> createState() => _FridgeViewState();
}

class _FridgeViewState extends State<FridgeView> {
  double fridgeTemp = 4; // ngăn mát: 1..7°C
  double freezerTemp = -18; // ngăn đông: -24..-15°C
  bool powerCool = false;
  bool powerFreeze = false;
  bool iceMaker = true;
  bool ecoMode = false;
  bool doorAlert = true;

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: widget.name, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              children: [
                // Nhiệt độ ngăn mát
                _tempCard(
                  title: s.fridgeCompartment,
                  icon: Icons.kitchen,
                  value: fridgeTemp,
                  min: 1,
                  max: 7,
                  onChanged: (v) => setState(() => fridgeTemp = v.roundToDouble()),
                ),
                const SizedBox(height: 16),
                // Nhiệt độ ngăn đông
                _tempCard(
                  title: s.freezerCompartment,
                  icon: Icons.ac_unit,
                  value: freezerTemp,
                  min: -24,
                  max: -15,
                  onChanged: (v) => setState(() => freezerTemp = v.roundToDouble()),
                ),
                const SizedBox(height: 16),
                // 4 chế độ bật/tắt dạng lưới 2x2
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: DeviceToggleCard(
                        name: s.powerCool,
                        icon: Icons.air,
                        isOn: powerCool,
                        onChanged: (v) => setState(() => powerCool = v),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DeviceToggleCard(
                        name: s.powerFreeze,
                        icon: Icons.ac_unit,
                        isOn: powerFreeze,
                        onChanged: (v) => setState(() => powerFreeze = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: DeviceToggleCard(
                        name: s.iceMaker,
                        icon: Icons.icecream,
                        isOn: iceMaker,
                        onChanged: (v) => setState(() => iceMaker = v),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: DeviceToggleCard(
                        name: s.ecoMode,
                        icon: Icons.eco,
                        isOn: ecoMode,
                        onChanged: (v) => setState(() => ecoMode = v),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Cảnh báo cửa mở: hàng chữ trắng trên nền tối
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(s.doorAlert,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white)),
                      ),
                      Switch.adaptive(
                        value: doorAlert,
                        activeTrackColor: AppColors.pinkAccent,
                        onChanged: (v) => setState(() => doorAlert = v),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Card nhiệt độ: tiêu đề + giá trị °C to màu hồng + slider
  Widget _tempCard({
    required String title,
    required IconData icon,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return CardView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 22, color: AppColors.pinkAccent),
              const SizedBox(width: 10),
              Expanded(
                child: Text(title,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
              ),
              Text('${value.toInt()}°C',
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.pinkAccent)),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: CupertinoSlider(
              value: value,
              min: min,
              max: max,
              activeColor: AppColors.pinkAccent,
              onChanged: onChanged,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${min.toInt()}°C', style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
              Text('${max.toInt()}°C', style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
            ],
          ),
        ],
      ),
    );
  }
}
