import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/segmented_tabs.dart';
import '../widgets/auth_header.dart';
import '../widgets/sign_in_form.dart';
import '../widgets/sign_up_form.dart';
import '../widgets/social_section.dart';

class AuthPage extends StatefulWidget {
  final int initialTab;
  const AuthPage({super.key, this.initialTab = 0});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late int _tab = widget.initialTab;
  bool get _isSignIn => _tab == 0;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          child: Column(
            children: [
              const AuthHeader(),
              const SizedBox(height: 24),
              SegmentedTabs(
                tabs: const ['Sign In', 'Sign Up'],
                index: _tab,
                onChanged: (i) => setState(() => _tab = i),
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_isSignIn ? 'Welcome back' : 'Create your account',
                          style: AppText.heading(20, c.textPrimary, ls: -0.2, h: 28 / 20)),
                      const SizedBox(height: 4),
                      Text(
                        _isSignIn
                            ? 'Take a breath. Check in with your energy and pace.'
                            : 'A calm space to understand your energy and pace.',
                        style: AppText.body(14, c.textSecondary, h: 20 / 14),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              AppCard(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: _isSignIn
                      ? SignInForm(
                    key: const ValueKey('in'),
                    onForgot: () => context.push(Routes.forgotPassword),
                    onSubmit: () => context.go(Routes.dashboard),                  )
                      : SignUpForm(
                    key: const ValueKey('up'),
                    onSubmit: () => context.go(Routes.assessmentStep1),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const SocialSection(),
            ],
          ),
        ),
      ),
    );
  }
}