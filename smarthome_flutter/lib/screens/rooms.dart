import 'package:flutter/material.dart';

import '../l10n.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets.dart';
import 'living_room.dart';

/// 5.4 — Lưới phòng 2 cột trên nền gradient (tab Home)
class RoomsView extends StatelessWidget {
  const RoomsView({super.key});

  // Icon + nhiệt độ cố định; tên phòng theo ngôn ngữ (mapping theo thứ tự)
  static const _icons = [Icons.bed, Icons.weekend, Icons.chair_alt, Icons.bathtub_outlined, Icons.tv, Icons.kitchen];
  static const _temps = [24, 24, 23, 24, 24, 24];

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    final rooms = [
      for (var i = 0; i < _icons.length; i++)
        Room(name: s.roomNames[i], icon: _icons[i], temp: _temps[i]),
    ];
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.home, subtitle: s.roomsSubtitle),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                for (final room in rooms)
                  // Bấm ô phòng -> push màn điều khiển phòng khách
                  GestureDetector(
                    onTap: () => Navigator.of(context)
                        .push(MaterialPageRoute(builder: (_) => const LivingRoomView())),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.cardWhite,
                        borderRadius: BorderRadius.circular(AppRadius.card),
                      ),
                      child: Column(
                        children: [
                          const Spacer(),
                          Icon(room.icon, size: 40, color: AppColors.pinkAccent),
                          const Spacer(),
                          Text(room.name,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
                          const SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Text('${room.temp}°',
                                style: const TextStyle(fontSize: 14, color: AppColors.textGrey)),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
