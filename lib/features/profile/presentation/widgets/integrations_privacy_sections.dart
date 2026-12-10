import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import 'settings_kit.dart';

class IntegrationsSection extends StatelessWidget {
  const IntegrationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          icon: Icons.hub_outlined,
          title: 'Academic & Biometric Integrations',
        ),
        const SizedBox(height: 8),
        SettingsCard(
          child: Column(
            children: const [
              _IntegrationRow(
                icon: Icons.watch_outlined,
                title: 'Apple Health & Wearables',
                subtitle: 'Connected (Oura Ring / Apple Watch)',
                connected: true,
              ),
              SizedBox(height: 16),
              _IntegrationRow(
                icon: Icons.calendar_month_outlined,
                title: 'Academic Calendar',
                subtitle: 'Google Calendar (Exam schedule imported)',
                connected: true,
              ),
              SizedBox(height: 16),
              _IntegrationRow(
                icon: Icons.laptop_outlined,
                title: 'Canvas LMS Integration',
                subtitle: 'Assignment due date workload projection',
                connected: false,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _IntegrationRow extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final bool connected;
  const _IntegrationRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.connected,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InsetBox(
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.inkFill,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: context.onInkFill),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppText.body(
                    14,
                    context.ink,
                    w: FontWeight.w500,
                    ls: 0.14,
                    h: 20 / 14,
                  ),
                ),
                Text(
                  subtitle,
                  style: AppText.body(12, c.textSecondary, h: 18 / 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (connected)
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: context.inkFill,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 16, color: context.ink),
              ],
            )
          else
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: context.inkFill,
                borderRadius: BorderRadius.circular(9999),
              ),
              child: Text(
                'Manage',
                style: AppText.body(
                  11,
                  context.onInkFill,
                  w: FontWeight.w500,
                  ls: 0.33,
                  h: 14 / 11,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class PrivacySection extends StatelessWidget {
  const PrivacySection({super.key});

  Future<void> _confirmDelete(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete account & vault?'),
        content: const Text(
          'This permanently removes your account and all logged data. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(
              'Delete',
              style: TextStyle(color: Color(0xFFBA1A1A)),
            ),
          ),
        ],
      ),
    );
    if (ok == true) {
      // TODO: call backend delete account
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          icon: Icons.lock_outline,
          title: 'Data Privacy & Ethics',
        ),
        const SizedBox(height: 8),
        SettingsCard(
          child: Column(
            children: [
              InsetBox(
                padding: const EdgeInsets.all(15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.shield_outlined, size: 18, color: context.ink),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Student Privacy Guarantee',
                            style: AppText.body(
                              12,
                              context.ink,
                              w: FontWeight.w600,
                              ls: 0.24,
                              h: 16 / 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text:
                                      'Your burnout data is stored client-encrypted and is ',
                                  style: AppText.body(
                                    12,
                                    c.textSecondary,
                                    h: 19.5 / 12,
                                  ),
                                ),
                                TextSpan(
                                  text: 'NEVER',
                                  style: AppText.body(
                                    12,
                                    context.ink,
                                    w: FontWeight.w600,
                                    h: 19.5 / 12,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      ' shared with your university professors, advisors, or administrators without explicit, authenticated consent.',
                                  style: AppText.body(
                                    12,
                                    c.textSecondary,
                                    h: 19.5 / 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () {}, // TODO: export JSON
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: context.inkFill,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0D000000),
                        offset: Offset(0, 1),
                        blurRadius: 1,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.download_outlined,
                        size: 15,
                        color: context.onInkFill,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Export My Data (JSON)',
                        style: AppText.body(
                          14,
                          context.onInkFill,
                          w: FontWeight.w600,
                          ls: 0.14,
                          h: 20 / 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () => _confirmDelete(context),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 17,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: dark
                        ? const Color(0x1AFF8A8A)
                        : const Color(0xFFFFF5F5),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: dark
                          ? const Color(0x4DFF8A8A)
                          : const Color(0xFFFFDAD6),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.delete_outline,
                        size: 16,
                        color: dark
                            ? const Color(0xFFFF8A8A)
                            : const Color(0xFFBA1A1A),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Delete Account & Vault',
                        style: AppText.body(
                          14,
                          dark
                              ? const Color(0xFFFF8A8A)
                              : const Color(0xFFBA1A1A),
                          w: FontWeight.w600,
                          ls: 0.14,
                          h: 20 / 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final link = AppText.body(
      11,
      c.textSecondary,
      w: FontWeight.w500,
      ls: 0.33,
      h: 14 / 11,
    );
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 24),
      child: Column(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: c.surfaceVariant,
              shape: BoxShape.circle,
              border: Border.all(color: context.hairline),
            ),
            child: Icon(
              Icons.psychology_outlined,
              size: 15,
              color: context.ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'ReVive • v2.4.0 (Build 309)',
            style: AppText.body(
              11,
              context.ink,
              w: FontWeight.w600,
              ls: 0.33,
              h: 14 / 11,
            ),
          ),
          const SizedBox(height: 2),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 320),
            child: Text(
              'Built with Cognitive Resilience Science • Palo Alto & Boston',
              textAlign: TextAlign.center,
              style: AppText.body(12, c.textSecondary, h: 18 / 12),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Clinical Research', style: link),
              const SizedBox(width: 12),
              Text('•', style: link),
              const SizedBox(width: 12),
              Text('Ethics Policy', style: link),
              const SizedBox(width: 12),
              Text('•', style: link),
              const SizedBox(width: 12),
              Text('Support', style: link),
            ],
          ),
        ],
      ),
    );
  }
}
