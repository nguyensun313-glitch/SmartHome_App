import 'package:flutter/material.dart';

import '../l10n.dart';
import '../widgets.dart';

/// 5.10 — Danh sách kịch bản dạng text trên nền gradient
class ScenesView extends StatelessWidget {
  const ScenesView({super.key});

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.scenesTitle, onBack: () => Navigator.of(context).pop()),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              itemCount: s.sceneItems.length,
              separatorBuilder: (_, _) => Divider(color: Colors.white.withValues(alpha: 0.2), height: 1),
              itemBuilder: (context, i) {
                final (title, detail) = s.sceneItems[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                      const SizedBox(height: 6),
                      Text(detail,
                          style: TextStyle(fontSize: 14, color: Colors.white.withValues(alpha: 0.7))),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
