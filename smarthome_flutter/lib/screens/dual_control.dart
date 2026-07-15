import 'package:flutter/cupertino.dart' show CupertinoSlider;
import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// 5.9 — 2 thanh trượt DỌC điều khiển độc lập
class DualControlView extends StatefulWidget {
  const DualControlView({super.key});

  @override
  State<DualControlView> createState() => _DualControlViewState();
}

class _DualControlViewState extends State<DualControlView> {
  double value1 = 0.67;
  double value2 = 0.36;

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.control, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _sliderCard(s.ceilingLight, Icons.lightbulb_outline, value1,
                    (v) => setState(() => value1 = v)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _sliderCard(
                    s.floorLamp, Icons.light, value2, (v) => setState(() => value2 = v)),
              ),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              Expanded(child: PrimaryButton(title: s.apply, onPressed: () {})),
              const SizedBox(width: 16),
              // Đặt lại về giá trị mặc định ban đầu
              Expanded(
                child: SecondaryButton(
                    title: s.reset,
                    onPressed: () => setState(() {
                          value1 = 0.67;
                          value2 = 0.36;
                        })),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _sliderCard(String title, IconData icon, double value, ValueChanged<double> onChanged) {
    return CardView(
      child: Column(
        children: [
          Text(title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
          const SizedBox(height: 16),
          // Slider dọc: RotatedBox xoay slider ngang -90° (quarterTurns 3),
          // SizedBox giới hạn chiều cao 180 để slider chiếm đúng cột hẹp
          SizedBox(
            height: 180,
            child: RotatedBox(
              quarterTurns: 3,
              child:
                  CupertinoSlider(value: value, activeColor: AppColors.pinkAccent, onChanged: onChanged),
            ),
          ),
          const SizedBox(height: 16),
          // Phần trăm hiển thị đổi thật theo slider
          Text('${(value * 100).round()}%',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.pinkAccent)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.fieldBorder),
            ),
            child: Icon(icon, size: 16, color: AppColors.pinkAccent),
          ),
        ],
      ),
    );
  }
}
