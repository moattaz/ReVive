import 'package:flutter/material.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_pill_button.dart';

class SignInForm extends StatefulWidget {
  final VoidCallback onForgot;
  final VoidCallback onSubmit;
  const SignInForm({super.key, required this.onForgot, required this.onSubmit});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AppTextField(
          label: 'Student Email',
          hint: 'you@university.edu',
          prefixIcon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: 'Password',
          hint: 'Enter your password',
          prefixIcon: Icons.lock_outline,
          obscure: _obscure,
          onToggleObscure: () => setState(() => _obscure = !_obscure),
          actionLabel: 'Forgot password?',
          onAction: widget.onForgot,
        ),
        const SizedBox(height: 20),
        PrimaryPillButton(
          label: 'Sign In',
          trailingIcon: Icons.arrow_forward,
          onPressed: widget.onSubmit,
        ),
      ],
    );
  }
}