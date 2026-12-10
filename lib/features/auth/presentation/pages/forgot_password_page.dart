import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_pill_button.dart';
import '../widgets/auth_header.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  bool _sent = false; // UI-only state; real logic comes with the backend

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconBg = isDark ? const Color(0x26FDF1CC) : const Color(0xFFEEE2BE);
    final iconFg = isDark ? const Color(0xFFFDF1CC) : c.primary;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => context.pop(),
                  icon: Icon(Icons.arrow_back, color: c.textPrimary),
                ),
              ),
              const AuthHeader(),
              const SizedBox(height: 32),
              AppCard(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: _sent ? _success(c, iconBg, iconFg) : _form(c, iconBg, iconFg),
                ),
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () => context.pop(),
                child: Text('Back to Sign In',
                    style: AppText.body(12, c.link, w: FontWeight.w500, ls: 0.24)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _badge(Color bg, Color fg, IconData icon) => Container(
    width: 48,
    height: 48,
    decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
    child: Icon(icon, size: 22, color: fg),
  );

  Widget _form(AppColors c, Color bg, Color fg) => Column(
    key: const ValueKey('form'),
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _badge(bg, fg, Icons.lock_reset),
      const SizedBox(height: 16),
      Text('Reset your password',
          style: AppText.heading(20, c.textPrimary, ls: -0.2, h: 28 / 20)),
      const SizedBox(height: 4),
      Text("Enter your student email and we'll send you a link to get back in.",
          style: AppText.body(14, c.textSecondary, h: 20 / 14)),
      const SizedBox(height: 20),
      const AppTextField(
        label: 'Student Email',
        hint: 'you@university.edu',
        prefixIcon: Icons.mail_outline,
        keyboardType: TextInputType.emailAddress,
      ),
      const SizedBox(height: 20),
      PrimaryPillButton(
        label: 'Send Reset Link',
        trailingIcon: Icons.arrow_forward,
        onPressed: () => setState(() => _sent = true),
      ),
    ],
  );

  Widget _success(AppColors c, Color bg, Color fg) => Column(
    key: const ValueKey('sent'),
    children: [
      _badge(bg, fg, Icons.mark_email_read_outlined),
      const SizedBox(height: 16),
      Text('Check your inbox',
          textAlign: TextAlign.center,
          style: AppText.heading(20, c.textPrimary, ls: -0.2, h: 28 / 20)),
      const SizedBox(height: 4),
      Text("If an account exists for that email, a reset link is on its way.",
          textAlign: TextAlign.center,
          style: AppText.body(14, c.textSecondary, h: 20 / 14)),
      const SizedBox(height: 20),
      PrimaryPillButton(label: 'Back to Sign In', onPressed: () => context.pop()),
      const SizedBox(height: 8),
      TextButton(
        onPressed: () => setState(() => _sent = false),
        child: Text('Use a different email',
            style: AppText.body(12, c.link, w: FontWeight.w500, ls: 0.24)),
      ),
    ],
  );
}