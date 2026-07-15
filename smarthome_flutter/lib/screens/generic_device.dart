import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// Màn điều khiển chung cho thiết bị chưa có màn chuyên biệt (TV, tủ lạnh...)
/// Hiển thị đúng tên + icon của thiết bị được bấm
class GenericDeviceView extends StatefulWidget {
  const GenericDeviceView({super.key, required this.name, required this.icon});

  final String name;
  final IconData icon;

  @override
  State<GenericDeviceView> createState() => _GenericDeviceViewState();
}

class _GenericDeviceViewState extends State<GenericDeviceView> {
  bool isOn = true;
  double powerLevel = 0.5;

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: widget.name, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 24),
          CardView(
            child: Column(
              children: [
                Icon(widget.icon, size: 64, color: AppColors.pinkAccent),
                const SizedBox(height: 20),
                // Bật/tắt thiết bị
                Row(
                  children: [
                    Expanded(
                      child: Text(s.deviceOn,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
                    ),
                    Switch.adaptive(
                      value: isOn,
                      activeTrackColor: AppColors.pinkAccent,
                      onChanged: (v) => setState(() => isOn = v),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Công suất: chỉ chỉnh được khi đang bật
                Row(
                  children: [
                    Expanded(
                      child: Text(s.powerLevel,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 14, color: AppColors.textGrey)),
                    ),
                    Text('${(powerLevel * 100).round()}%',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.pinkAccent)),
                  ],
                ),
                SizedBox(
                  width: double.infinity,
                  child: CupertinoSlider(
                    value: powerLevel,
                    activeColor: AppColors.pinkAccent,
                    onChanged: isOn ? (v) => setState(() => powerLevel = v) : null,
                  ),
                ),
                const SizedBox(height: 16),
                PrimaryButton(title: s.timer, icon: Icons.access_time, onPressed: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
