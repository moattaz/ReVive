import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/theme_provider.dart';
import '../providers/profile_provider.dart';
import 'settings_kit.dart';

class AppearanceSection extends ConsumerWidget {
  final ProfileState s;
  const AppearanceSection({super.key, required this.s});

  static const _modes = [ThemeMode.light, ThemeMode.dark, ThemeMode.system];
  static const _labels = ['Light Mode', 'Dark Mode', 'Auto System'];
  static const _icons = [Icons.light_mode_outlined, Icons.dark_mode_outlined, Icons.brightness_auto_outlined];
  static const _chip = ['Serene Light', 'Midnight Calm', 'Auto'];
  static const _titles = ['Light Mode Active', 'Dark Mode Active', 'Auto System Active'];
  static const _bodies = [
    'Warm cream and alabaster palette tuned for daytime clarity and calm focus. Reduces glare during extended research and reading sessions.',
    'Deep midnight navy with soft gold accents, tuned for low-light study. Reduces eye strain and bright-screen exposure in the evening.',
    'Follows your device appearance and switches automatically between Light and Dark throughout the day.',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.colors;
    final mode = ref.watch(themeModeProvider);
    final idx = _modes.indexOf(mode);
    final n = ref.read(profileProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(icon: Icons.palette_outlined, title: 'Appearance & Theme', trailing: StatusChip(_chip[idx])),
        const SizedBox(height: 8),
        SettingsCard(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: c.surfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: context.isDark ? c.border : const Color(0xCCE3E2DF)),
                ),
                child: Row(
                  children: [
                    for (var i = 0; i < 3; i++) ...[
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => ref.read(themeModeProvider.notifier).set(_modes[i]),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: i == idx ? context.inkFill : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: i == idx
                                  ? const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)]
                                  : null,
                            ),
                            child: Column(
                              children: [
                                Icon(_icons[i], size: 18, color: i == idx ? context.onInkFill : c.textSecondary),
                                const SizedBox(height: 4),
                                Text(_labels[i],
                                    style: AppText.body(11, i == idx ? context.onInkFill : c.textSecondary,
                                        w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (i != 2) const SizedBox(width: 4),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              InsetBox(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(_icons[idx], size: 20, color: context.ink),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_titles[idx],
                              style: AppText.body(12, context.ink, w: FontWeight.w600, ls: 0.24, h: 16 / 12)),
                          const SizedBox(height: 2),
                          Text(_bodies[idx], style: AppText.body(12, c.textSecondary, h: 19.5 / 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              ToggleRow(
                title: 'Circadian Warm Shifting',
                subtitle: 'Subtly warms interface tones past 9:00 PM',
                value: s.circadian,
                onChanged: n.setCircadian,
              ),
              const SizedBox(height: 4),
              ToggleRow(
                title: 'Gentle Indicator Glow',
                subtitle: 'Soft ambient radiance on critical burnout warnings',
                value: s.glow,
                onChanged: n.setGlow,
              ),
            ],
          ),
        ),
      ],
    );
  }
}