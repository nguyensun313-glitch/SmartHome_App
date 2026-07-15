import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';
import 'device_schedule.dart';
import 'scenes.dart';
import 'settings.dart';

/// 5.3 — Menu: header indigo + card trắng chứa danh sách dòng menu
class MenuView extends StatelessWidget {
  const MenuView({super.key, this.onSwitchTab, this.onLogout});

  final ValueChanged<int>? onSwitchTab;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    final lang = LanguageScope.of(context);
    final s = lang.strings;

    void push(Widget screen) =>
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => screen));

    // Danh sách dòng menu: (nhãn, icon, hành động)
    final items = <(String, IconData, VoidCallback)>[
      (s.overview, Icons.grid_view, () => onSwitchTab?.call(0)),      // Tổng quan -> tab Nhà
      (s.devices, Icons.grid_view, () => onSwitchTab?.call(1)),       // Thiết bị -> tab Thiết bị
      (s.schedules, Icons.access_time, () => push(const DeviceScheduleView())),
      (s.scenesTitle, Icons.list, () => push(const ScenesView())),
      (s.statistics, Icons.bar_chart, () => onSwitchTab?.call(2)),    // Thống kê -> tab Thống kê
      (s.settings, Icons.settings_outlined, () => push(const SettingsView())),
    ];

    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(
            title: s.home,
            subtitle: s.menu,
            trailing: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: CircleAvatar(
                backgroundColor: Colors.white.withValues(alpha: 0.15),
                child: const Icon(Icons.person_outline, color: Colors.white, size: 20),
              ),
            ),
          ),
          const SizedBox(height: 24),
          CardView(
            child: Column(
              children: [
                for (final (label, icon, action) in items) ...[
                  _row(label, icon, action),
                  const Divider(height: 1),
                ],
                // Dòng đổi ngôn ngữ: bấm để chuyển Việt <-> Anh
                InkWell(
                  key: const Key('languageRow'),
                  onTap: lang.toggle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(
                      children: [
                        const SizedBox(
                            width: 28, child: Icon(Icons.language, size: 18, color: AppColors.pinkAccent)),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(s.language,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.indigoDeep)),
                        ),
                        Text(s.languageName,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.pinkAccent)),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 1),
                // Đăng xuất -> root đưa về màn Welcome
                _row(s.logout, Icons.logout, () => onLogout?.call()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(String label, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: Row(
          children: [
            SizedBox(width: 28, child: Icon(icon, size: 18, color: AppColors.pinkAccent)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.indigoDeep)),
            ),
            const Icon(Icons.chevron_right, size: 18, color: AppColors.textGrey),
          ],
        ),
      ),
    );
  }
}
