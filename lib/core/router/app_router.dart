import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/alerts/presentation/pages/alerts_page.dart';
import '../../features/assessment/presentation/pages/step1_page.dart';
import '../../features/assessment/presentation/pages/step2_page.dart';
import '../../features/auth/presentation/pages/auth_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/check_in/presentation/pages/check_in_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/explainability/presentation/pages/explainability_page.dart';
import '../../features/intervention/presentation/pages/intervention_plan_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/progress/presentation/pages/progress_page.dart';
import '../../features/targets/presentation/pages/targets_ratios_page.dart';
import '../widgets/app_shell.dart';
import '../widgets/app_top_bar.dart';

class Routes {
  static const onboarding = '/onboarding';
  static const auth = '/auth';
  static const forgotPassword = '/forgot-password';
  static const dashboard = '/dashboard';
  static const insights = '/insights';
  static const plan = '/plan';
  static const targets = '/targets';
  static const profile = '/profile';
  static const assessmentStep1 = '/assessment/step-1';
  static const assessmentStep2 = '/assessment/step-2';
  static const alerts = '/alerts';
  static const checkIn = '/check-in';
  static const progress = '/progress';

}

class _Placeholder extends StatelessWidget {
  final String title;
  const _Placeholder(this.title);
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppTopBar(title: title),
    body: Center(child: Text('$title — coming next')),
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: Routes.onboarding,
    routes: [
      GoRoute(path: Routes.onboarding, builder: (_, __) => const OnboardingPage()),
      GoRoute(path: Routes.auth, builder: (_, __) => const AuthPage()),
      GoRoute(path: Routes.forgotPassword, builder: (_, __) => const ForgotPasswordPage()),
      GoRoute(path: Routes.assessmentStep1, builder: (_, __) => const Step1Page()),
      GoRoute(path: Routes.assessmentStep2, builder: (_, __) => const Step2Page()),
      GoRoute(path: Routes.profile, builder: (_, __) => const ProfilePage()),
      GoRoute(path: Routes.alerts, builder: (_, __) => const AlertsPage()),
      GoRoute(path: Routes.checkIn, builder: (_, __) => const CheckInPage()),
      GoRoute(path: Routes.progress, builder: (_, __) => const ProgressPage()),
      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.dashboard, builder: (_, __) => const DashboardPage()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.insights, builder: (_, __) => const ExplainabilityPage()),          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.plan, builder: (_, __) => const InterventionPlanPage()),          ]),
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.targets, builder: (_, __) => const TargetsRatiosPage()),          ]),
        ],
      ),
    ],
  );
});