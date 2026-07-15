import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'theme.dart';

/// Khung màn nền gradient tối dùng chung: SafeArea + padding ngang 20
class DarkScreen extends StatelessWidget {
  const DarkScreen({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: indigoBackground,
        child: SafeArea(
          child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: child),
        ),
      ),
    );
  }
}

/// Nút hồng đặc, chữ in hoa (tương đương PrimaryButton bên SwiftUI)
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.title, required this.onPressed, this.icon});

  final String title;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.pinkAccent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.control)),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[Icon(icon, size: 18, color: Colors.white), const SizedBox(width: 8)],
            Text(
              title.toUpperCase(),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 1, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

/// Nút viền hồng, nền trong suốt
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({super.key, required this.title, required this.onPressed});

  final String title;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.pinkAccent, width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.control)),
        ),
        onPressed: onPressed,
        child: Text(
          title.toUpperCase(),
          style: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 1, color: AppColors.pinkAccent),
        ),
      ),
    );
  }
}

/// Header màn hình: nút back + tiêu đề (+ phụ đề, + widget phải)
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, this.subtitle, this.onBack, this.trailing});

  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (onBack != null)
          IconButton(
            key: const Key('screenHeaderBack'),
            onPressed: onBack,
            icon: const Icon(Icons.chevron_left, color: Colors.white, size: 28),
            padding: EdgeInsets.zero,
          ),
        const Spacer(),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white)),
              if (subtitle != null)
                Text(subtitle!, style: TextStyle(fontSize: 14, color: Colors.white.withValues(alpha: 0.7))),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// Khung card trắng bo góc dùng chung
class CardView extends StatelessWidget {
  const CardView({super.key, this.padding = 20, this.radius = 20, required this.child});

  final double padding;
  final double radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Dùng Material để ink splash / ListTile vẽ đúng trên nền card trắng
    return Material(
      color: AppColors.cardWhite,
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(padding),
        child: child,
      ),
    );
  }
}

/// Card trắng: icon + tên thiết bị + Switch
class DeviceToggleCard extends StatelessWidget {
  const DeviceToggleCard(
      {super.key, required this.name, required this.icon, required this.isOn, required this.onChanged});

  final String name;
  final IconData icon;
  final bool isOn;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 28, color: AppColors.pinkAccent),
          const SizedBox(height: 12),
          Text(name,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
          const SizedBox(height: 8),
          // Công tắc kiểu iOS
          Switch.adaptive(value: isOn, onChanged: onChanged, activeTrackColor: AppColors.pinkAccent),
        ],
      ),
    );
  }
}

/// Mặt số tròn: 40 vạch tick, cung quét 280°, tô sáng theo giá trị
class CircularDial extends StatelessWidget {
  const CircularDial({
    super.key,
    required this.value,
    this.minValue = 10,
    this.maxValue = 30,
    this.unit = '°',
    required this.caption,
    this.onIncrease,
    this.onDecrease,
  });

  final int value;
  final int minValue;
  final int maxValue;
  final String unit;
  final String caption;
  final VoidCallback? onIncrease;
  final VoidCallback? onDecrease;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(240, 240),
            painter: _DialPainter(
              ratio: ((value - minValue) / (maxValue - minValue)).clamp(0.0, 1.0),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(caption, style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
              const SizedBox(height: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (onDecrease != null)
                    IconButton(
                      key: const Key('dialMinus'),
                      onPressed: onDecrease,
                      icon: const Icon(Icons.remove, color: AppColors.pinkAccent),
                    ),
                  Text('$value$unit',
                      style: const TextStyle(
                          fontSize: 46, fontWeight: FontWeight.bold, color: AppColors.indigoDeep)),
                  if (onIncrease != null)
                    IconButton(
                      key: const Key('dialPlus'),
                      onPressed: onIncrease,
                      icon: const Icon(Icons.add, color: AppColors.pinkAccent),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter({required this.ratio});

  final double ratio;

  static const tickCount = 40;
  static const sweep = 280.0; // độ cung quét
  static const startAngle = 130.0;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = math.min(size.width, size.height) / 2;
    final center = Offset(size.width / 2, size.height / 2);
    for (var i = 0; i < tickCount; i++) {
      // góc của vạch thứ i: đi từ startAngle, quét đều hết cung sweep
      final deg = startAngle + sweep * i / (tickCount - 1);
      final rad = deg * math.pi / 180;
      final cosA = math.cos(rad);
      final sinA = math.sin(rad);
      const inner = 22.0;
      final active = i <= (tickCount - 1) * ratio;
      final paint = Paint()
        ..color = active ? AppColors.pinkAccent : AppColors.pinkAccent.withValues(alpha: 0.2)
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        Offset(center.dx + (radius - inner) * cosA, center.dy + (radius - inner) * sinA),
        Offset(center.dx + radius * cosA, center.dy + radius * sinA),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_DialPainter oldDelegate) => oldDelegate.ratio != ratio;
}

/// Biểu đồ cột: cột nổi bật dùng gradient hồng
class BarChartView extends StatelessWidget {
  const BarChartView({super.key, required this.values, required this.labels, this.highlightIndex = -1});

  final List<double> values;
  final List<String> labels;
  final int highlightIndex;

  @override
  Widget build(BuildContext context) {
    final maxV = values.reduce(math.max);
    return SizedBox(
      height: 180,
      child: LayoutBuilder(builder: (context, constraints) {
        final colWidth = constraints.maxWidth / values.length;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var i = 0; i < values.length; i++)
              SizedBox(
                width: colWidth,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: colWidth * 0.45,
                      height: values[i] / maxV * (180 - 28),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        gradient: i == highlightIndex
                            ? const LinearGradient(
                                colors: [AppColors.pinkAccent, AppColors.pinkLight],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter)
                            : null,
                        color: i == highlightIndex ? null : AppColors.pinkLight.withValues(alpha: 0.4),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(labels[i],
                        style: TextStyle(
                            fontSize: 11,
                            color: i == highlightIndex ? AppColors.pinkAccent : AppColors.textGrey)),
                  ],
                ),
              ),
          ],
        );
      }),
    );
  }
}
