import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// Màn Cài đặt: toggle hệ thống + đổi ngôn ngữ + phiên bản
class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  bool notificationsOn = true;
  bool soundsOn = true;

  @override
  Widget build(BuildContext context) {
    final lang = LanguageScope.of(context);
    final s = lang.strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.settings, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 24),
          CardView(
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: AppColors.pinkAccent,
                  value: notificationsOn,
                  onChanged: (v) => setState(() => notificationsOn = v),
                  title: _label(Icons.notifications_outlined, s.notifications),
                ),
                const Divider(height: 1),
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsets.zero,
                  activeTrackColor: AppColors.pinkAccent,
                  value: soundsOn,
                  onChanged: (v) => setState(() => soundsOn = v),
                  title: _label(Icons.volume_up_outlined, s.sounds),
                ),
                const Divider(height: 1),
                // Đổi ngôn ngữ ngay trong Cài đặt
                InkWell(
                  onTap: lang.toggle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Row(
                      children: [
                        Expanded(child: _label(Icons.language, s.language)),
                        Text(s.languageName,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.pinkAccent)),
                      ],
                    ),
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    children: [
                      Expanded(child: _label(Icons.info_outline, s.version)),
                      const Text('1.0', style: TextStyle(fontSize: 14, color: AppColors.textGrey)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width: 28, child: Icon(icon, size: 18, color: AppColors.pinkAccent)),
        const SizedBox(width: 14),
        Flexible(
          child: Text(text,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.indigoDeep)),
        ),
      ],
    );
  }
}
