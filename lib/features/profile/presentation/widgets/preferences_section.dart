import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../providers/profile_provider.dart';
import 'settings_kit.dart';

class PreferencesSection extends ConsumerWidget {
  final ProfileState s;
  const PreferencesSection({super.key, required this.s});

  static const _freq = ['Daily Evening', 'Twice Daily', 'Adaptive AI'];
  static const _freqIcons = [Icons.bedtime_outlined, Icons.repeat, Icons.auto_awesome];
  static const _freqChip = ['9:30 PM (Evening Wind-Down)', '9:00 AM & 9:30 PM', 'Timed by AI'];
  static const _sens = ['Conservative', 'Balanced', 'High'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final n = ref.read(profileProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(icon: Icons.notifications_none, title: 'Logging & Alert Preferences'),
        const SizedBox(height: 8),
        SettingsCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text('Logging Reminder Frequency',
                        style: AppText.body(14, context.ink, w: FontWeight.w500, ls: 0.14, h: 20 / 14)),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(_freqChip[s.frequency],
                        textAlign: TextAlign.right,
                        style: AppText.body(11, context.ink, w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text('When ReVive gently asks for your quick cognitive check-in.',
                  style: AppText.body(12, c.textSecondary, h: 18 / 12)),
              const SizedBox(height: 12),
              for (var i = 0; i < 3; i++) ...[
                OptionButton(
                  label: _freq[i],
                  icon: _freqIcons[i],
                  selected: s.frequency == i,
                  onTap: () => n.setFrequency(i),
                ),
                if (i != 2) const SizedBox(height: 8),
              ],
              const SizedBox(height: 14),
              Divider(color: context.hairline, height: 1),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text('Threshold Drift Sensitivity',
                        style: AppText.body(14, context.ink, w: FontWeight.w500, ls: 0.14, h: 20 / 14)),
                  ),
                  StatusChip(_sens[s.sensitivity]),
                ],
              ),
              const SizedBox(height: 8),
              Text('Alerts trigger when study-to-sleep ratio drifts >15% over 48 hours.',
                  style: AppText.body(12, c.textSecondary, h: 18 / 12)),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (var i = 0; i < 3; i++) ...[
                    Expanded(
                      child: OptionButton(
                        label: _sens[i],
                        selected: s.sensitivity == i,
                        onTap: () => n.setSensitivity(i),
                      ),
                    ),
                    if (i != 2) const SizedBox(width: 8),
                  ],
                ],
              ),
              const SizedBox(height: 16),
              ToggleRow(
                small: true,
                title: 'Exam Silent Buffer',
                subtitle: 'Silences non-critical nudges 3 hours before calendar exams',
                value: s.examSilent,
                onChanged: n.setExamSilent,
              ),
            ],
          ),
        ),
      ],
    );
  }
}