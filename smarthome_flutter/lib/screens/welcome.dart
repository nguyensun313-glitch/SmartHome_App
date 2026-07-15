import 'package:flutter/material.dart';

import '../l10n.dart';
import '../widgets.dart';

/// 5.1 — Màn chào mừng
class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key, required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final lang = LanguageScope.of(context);
    final s = lang.strings;
    return DarkScreen(
      child: Column(
        children: [
          // Nút đổi ngôn ngữ nhanh ở góc phải
          Align(
            alignment: Alignment.centerRight,
            child: OutlinedButton(
              key: const Key('languageToggle'),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white.withValues(alpha: 0.6)),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              ),
              onPressed: lang.toggle,
              child: Text(lang.language == AppLanguage.vi ? 'EN' : 'VI',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
          ),
          const Spacer(),
          const Text('SMART HOME',
              style: TextStyle(
                  fontSize: 40, fontWeight: FontWeight.bold, letterSpacing: 2, color: Colors.white)),
          const SizedBox(height: 32),
          const Icon(Icons.lightbulb_outline, size: 140, color: Colors.white),
          const Spacer(),
          PrimaryButton(title: s.start, onPressed: onStart),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(s.welcomeTagline,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.white.withValues(alpha: 0.8))),
          ),
        ],
      ),
    );
  }
}
