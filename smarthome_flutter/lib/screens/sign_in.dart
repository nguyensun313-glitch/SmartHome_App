import 'package:flutter/material.dart';

import '../l10n.dart';
import '../theme.dart';
import '../widgets.dart';

/// 5.2 — Màn đăng nhập: nền trắng, state cục bộ, không gọi API
class SignInView extends StatefulWidget {
  const SignInView({super.key, required this.onSignIn, required this.onSignUp, this.onBack});

  final VoidCallback onSignIn;
  final VoidCallback onSignUp;
  final VoidCallback? onBack; // quay về màn Welcome

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  bool isKept = false; // ghi nhớ đăng nhập

  InputDecoration _field(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textGrey),
        contentPadding: const EdgeInsets.all(16),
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
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              // Mũi tên quay lại Welcome — đồng bộ với các màn khác
              if (widget.onBack != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    key: const Key('signInBack'),
                    padding: EdgeInsets.zero,
                    onPressed: widget.onBack,
                    icon: const Icon(Icons.chevron_left, color: AppColors.indigoDeep, size: 28),
                  ),
                ),
              const SizedBox(height: 8),
              Text(s.signInTitle,
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.indigoDeep)),
              const SizedBox(height: 20),
              TextField(keyboardType: TextInputType.emailAddress, decoration: _field(s.email)),
              const SizedBox(height: 20),
              TextField(obscureText: true, decoration: _field(s.password)),
              const SizedBox(height: 20),
              Row(
                children: [
                  // Ô checkmark toggle "ghi nhớ đăng nhập"
                  GestureDetector(
                    onTap: () => setState(() => isKept = !isKept),
                    child: Icon(isKept ? Icons.check_box : Icons.check_box_outline_blank,
                        color: AppColors.pinkAccent),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(s.keepSignedIn,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, color: AppColors.indigoDeep)),
                  ),
                  Text(s.forgotPassword,
                      style: const TextStyle(fontSize: 14, color: AppColors.textGrey)),
                ],
              ),
              const SizedBox(height: 20),
              PrimaryButton(title: s.signInTitle, onPressed: widget.onSignIn),
              const SizedBox(height: 16),
              Center(child: Text(s.orText, style: const TextStyle(fontSize: 14, color: AppColors.textGrey))),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: SecondaryButton(title: 'Google', onPressed: () {})),
                  const SizedBox(width: 16),
                  Expanded(child: SecondaryButton(title: 'Apple', onPressed: () {})),
                ],
              ),
              const Spacer(),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(s.noAccount,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 14, color: AppColors.textGrey)),
                    ),
                    const SizedBox(width: 4),
                    GestureDetector(
                      onTap: widget.onSignUp,
                      child: Text(s.signUp,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.pinkAccent)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
