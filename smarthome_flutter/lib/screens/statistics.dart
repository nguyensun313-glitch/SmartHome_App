import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// 5.6 — Thống kê điện tiêu thụ: 3 trang tuần lướt ngang, chấm phân trang theo trang thật
class StatisticsView extends StatefulWidget {
  const StatisticsView({super.key});

  @override
  State<StatisticsView> createState() => _StatisticsViewState();
}

class _StatisticsViewState extends State<StatisticsView> {
  // Mock data 3 tuần x 7 ngày (kWh)
  static const List<List<double>> monthValues = [
    [9, 13, 11, 21, 14, 8, 12],
    [7, 10, 13, 9, 15, 11, 12],
    [10, 14, 9, 18, 12, 16, 11],
  ];

  int page = 0;

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.statistics),
          const SizedBox(height: 24),
          CardView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.powerConsumption,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
                const SizedBox(height: 8),
                // Lướt ngang đổi tháng; chấm dưới cập nhật theo trang
                SizedBox(
                  height: 300,
                  child: PageView.builder(
                    itemCount: monthValues.length,
                    onPageChanged: (i) => setState(() => page = i),
                    itemBuilder: (context, i) => _monthPage(s, i),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // 3 chấm phân trang: chấm sáng = trang hiện tại
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < monthValues.length; i++)
                Container(
                  width: 7,
                  height: 7,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i == page ? AppColors.pinkAccent : Colors.white.withValues(alpha: 0.4),
                  ),
                ),
            ],
          ),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _monthPage(AppStrings s, int index) {
    final values = monthValues[index];
    // Chỉ số tính thật từ data: trung bình + cao nhất, cột cao nhất được highlight
    final peak = values.reduce((a, b) => a > b ? a : b);
    final average = (values.reduce((a, b) => a + b) / values.length).floor();
    final highlight = values.indexOf(peak);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(s.weekCaptions[index], style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
        const SizedBox(height: 16),
        BarChartView(values: values, labels: s.dayLabels, highlightIndex: highlight),
        const SizedBox(height: 16),
        _legendRow(AppColors.pinkLight, s.dailyAverage, '$average kWh'),
        const SizedBox(height: 10),
        _legendRow(AppColors.pinkAccent, s.peak, '${peak.toInt()} kWh'),
      ],
    );
  }

  Widget _legendRow(Color color, String label, String value) {
    return Row(
      children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(label,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 14, color: AppColors.textGrey)),
        ),
        Text(value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.indigoDeep)),
      ],
    );
  }
}
