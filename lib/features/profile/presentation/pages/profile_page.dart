import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../providers/profile_provider.dart';
import '../widgets/appearance_section.dart';
import '../widgets/integrations_privacy_sections.dart';
import '../widgets/preferences_section.dart';
import '../widgets/profile_hero.dart';
import '../widgets/settings_kit.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final async = ref.watch(profileProvider);

    return Scaffold(
      appBar: AppTopBar(
        title: 'Profile & Settings',
        showBack: true,
        showAlerts: false,
        extraActions: [
          IconButton(
            onPressed: () => context.push(Routes.checkIn),
            icon: Icon(Icons.edit_note, size: 22, color: c.textPrimary),
          ),
        ],
      ),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => const Center(child: Text('Something went wrong')),
        data: (s) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ACCOUNT SETTINGS',
                            style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.55, h: 14 / 11)),
                        const SizedBox(height: 2),
                        Text('Profile & Settings',
                            style: AppText.heading(20, context.ink, ls: -0.2, h: 20 / 20)),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {}, // TODO: edit profile
                    child: Container(
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: context.inkFill,
                        borderRadius: BorderRadius.circular(9999),
                        boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.edit_outlined, size: 13, color: context.onInkFill),
                          const SizedBox(width: 6),
                          Text('Edit',
                              style: AppText.body(12, context.onInkFill, w: FontWeight.w500, ls: 0.24, h: 16 / 12)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ProfileHero(p: s.profile, onStreakTap: () => context.push(Routes.progress)),
              const SizedBox(height: 24),
              AppearanceSection(s: s),
              const SizedBox(height: 24),
              PreferencesSection(s: s),
              const SizedBox(height: 24),
              const IntegrationsSection(),
              const SizedBox(height: 24),
              const PrivacySection(),
              const AppFooter(),
            ],
          ),
        ),
      ),
    );
  }
}