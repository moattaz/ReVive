import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class AppTextField extends StatelessWidget {
  final String label;
  final String hint;
  final IconData prefixIcon;
  final bool obscure;
  final VoidCallback? onToggleObscure;
  final String? actionLabel;
  final VoidCallback? onAction;
  final TextEditingController? controller;
  final TextInputType? keyboardType;

  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.prefixIcon,
    this.obscure = false,
    this.onToggleObscure,
    this.actionLabel,
    this.onAction,
    this.controller,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: AppText.body(12, c.textSecondary, w: FontWeight.w500, ls: 0.24)),
              if (actionLabel != null)
                GestureDetector(
                  onTap: onAction,
                  child: Text(actionLabel!,
                      style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.33)),
                ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        SizedBox(
          height: 48,
          child: TextField(
            controller: controller,
            obscureText: obscure,
            keyboardType: keyboardType,
            style: AppText.body(14, c.textPrimary),
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(prefixIcon, size: 18, color: c.textSecondary),
              prefixIconConstraints: const BoxConstraints(minWidth: 48),
              suffixIcon: onToggleObscure == null
                  ? null
                  : IconButton(
                onPressed: onToggleObscure,
                icon: Icon(
                  obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  size: 18,
                  color: c.textSecondary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}