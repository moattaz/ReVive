import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_pill_button.dart';

class SignUpForm extends StatefulWidget {
  final VoidCallback onSubmit;
  const SignUpForm({super.key, required this.onSubmit});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  bool _obscure = true;
  bool _obscureConfirm = true;
  bool _agree = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      children: [
        const AppTextField(
          label: 'Full Name',
          hint: 'Your full name',
          prefixIcon: Icons.person_outline,
        ),
        const SizedBox(height: 16),
        const AppTextField(
          label: 'Student Email',
          hint: 'you@university.edu',
          prefixIcon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: 'Password',
          hint: 'Create a password',
          prefixIcon: Icons.lock_outline,
          obscure: _obscure,
          onToggleObscure: () => setState(() => _obscure = !_obscure),
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: 'Confirm Password',
          hint: 'Re-enter your password',
          prefixIcon: Icons.lock_outline,
          obscure: _obscureConfirm,
          onToggleObscure: () => setState(() => _obscureConfirm = !_obscureConfirm),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _agree = !_agree),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 20,
                height: 20,
                margin: const EdgeInsets.only(top: 1),
                decoration: BoxDecoration(
                  color: _agree ? c.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: _agree ? c.primary : c.hint, width: 1.5),
                ),
                child: _agree
                    ? Icon(Icons.check, size: 14, color: c.onPrimary)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'I understand ReVive is a screening tool, not a medical diagnosis.',
                  style: AppText.body(12, c.textSecondary, h: 18 / 12),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        PrimaryPillButton(
          label: 'Create Account',
          trailingIcon: Icons.arrow_forward,
          onPressed: widget.onSubmit,
        ),
      ],
    );
  }
}