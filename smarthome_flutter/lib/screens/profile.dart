import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// Màn Hồ sơ: avatar + form sửa tên/email lưu thật vào SharedPreferences + thống kê nhà
class ProfileView extends StatefulWidget {
  const ProfileView({super.key, required this.prefs, this.onLogout});

  final SharedPreferences prefs;
  final VoidCallback? onLogout;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  late final TextEditingController nameCtrl;
  late final TextEditingController emailCtrl;
  bool showSaved = false;

  String get savedName => widget.prefs.getString('profile.name') ?? 'Minh Quang';
  String get savedEmail => widget.prefs.getString('profile.email') ?? 'leminhquangdev@gmail.com';

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: savedName);
    emailCtrl = TextEditingController(text: savedEmail);
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    super.dispose();
  }

  InputDecoration _field(String hint) => InputDecoration(
        hintText: hint,
        contentPadding: const EdgeInsets.all(12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: const BorderSide(color: AppColors.fieldBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.field),
          borderSide: const BorderSide(color: AppColors.pinkAccent),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final s = LanguageScope.of(context).strings;
    return DarkScreen(
      child: Column(
        children: [
          const SizedBox(height: 8),
          ScreenHeader(title: s.profile),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                // Avatar + tên hiển thị
                const Icon(Icons.account_circle, size: 84, color: Colors.white),
                const SizedBox(height: 10),
                Center(
                  child: Text(savedName,
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
                const SizedBox(height: 4),
                Center(
                  child: Text(savedEmail,
                      style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.7))),
                ),
                const SizedBox(height: 20),
                // Form sửa hồ sơ
                CardView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.fullName, style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
                      const SizedBox(height: 8),
                      TextField(key: const Key('nameField'), controller: nameCtrl, decoration: _field(s.fullName)),
                      const SizedBox(height: 14),
                      Text(s.email, style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
                      const SizedBox(height: 8),
                      TextField(
                          controller: emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          decoration: _field(s.email)),
                      if (showSaved) ...[
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(Icons.check_circle, size: 16, color: AppColors.pinkAccent),
                            const SizedBox(width: 6),
                            Text(s.saved,
                                style: const TextStyle(
                                    fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.pinkAccent)),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Thống kê nhà: khớp mock data (6 phòng, 4 thiết bị, 4 kịch bản)
                CardView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.myHome,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.indigoDeep)),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _stat('6', s.roomsUnit),
                          _stat('4', s.devices),
                          _stat('4', s.scenesTitle),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                PrimaryButton(
                  title: s.save,
                  onPressed: () {
                    // mapping state: ghi state cục bộ xuống SharedPreferences
                    widget.prefs.setString('profile.name', nameCtrl.text);
                    widget.prefs.setString('profile.email', emailCtrl.text);
                    setState(() => showSaved = true);
                  },
                ),
                const SizedBox(height: 14),
                SecondaryButton(title: s.logout, onPressed: () => widget.onLogout?.call()),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.pinkAccent)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textGrey)),
        ],
      ),
    );
  }
}
