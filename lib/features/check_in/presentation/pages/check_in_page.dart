import 'package:flutter/material.dart' hide Ink;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/theme/risk_palette.dart';
import '../providers/check_in_provider.dart';
import '../widgets/check_in_top_bar.dart';
import '../widgets/log_widgets.dart';

class CheckInPage extends ConsumerStatefulWidget {
  const CheckInPage({super.key});

  @override
  ConsumerState<CheckInPage> createState() => _CheckInPageState();
}

class _CheckInPageState extends ConsumerState<CheckInPage> {
  bool _saving = false;

  static const _sleepGoal = 7.5;
  static const _taskLimit = 5;
  static const _presets = [5.5, 6.5, 7.5, 8.5];
  static const _presetLabels = ['5.5h', '6.5h', '7.5h', '8.5h+'];
  static const _energyLabels = ['Drained', 'Low', 'Moderate', 'Steady', 'Rested'];
  static const _energyIcons = [
    Icons.sentiment_very_dissatisfied,
    Icons.sentiment_dissatisfied,
    Icons.sentiment_neutral,
    Icons.sentiment_satisfied,
    Icons.sentiment_very_satisfied,
  ];

  void _close() => context.canPop() ? context.pop() : context.go('/dashboard');

  Future<void> _save() async {
    setState(() => _saving = true);
    await ref.read(checkInProvider.notifier).save();
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Check-in saved')));
    _close();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    final p = RiskPalette.of(context);
    final ink = Ink.of(context);
    final s = ref.watch(checkInProvider);
    final n = ref.read(checkInProvider.notifier);

    final deficit = _sleepGoal - s.sleepHours;
    final deficitLabel = deficit <= 1.5 ? 'Light' : (deficit <= 3 ? 'Moderate' : 'Significant');
    final over = s.tasks - _taskLimit;
    final presetIdx = _presets.indexOf(s.sleepHours);

    return Scaffold(
      appBar: CheckInTopBar(onBack: _close, onClose: _close),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('EVENING REFLECTION',
                    style: AppText.body(11, c.link, w: FontWeight.w500, ls: 1.1, h: 14 / 11)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: dark ? c.chipBg : c.pill,
                    borderRadius: BorderRadius.circular(9999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.timer_outlined, size: 12, color: dark ? const Color(0xFFFDF1CC) : c.textSecondary),
                      const SizedBox(width: 4),
                      Text('~20s log',
                          style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : c.textSecondary,
                              w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text('Daily Check-In',
                style: AppText.heading(28, dark ? Colors.white : Colors.black, ls: -0.7, h: 36 / 28)
                    .copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text("Log today's actuals to recalibrate your cognitive capacity.",
                style: AppText.body(14, c.textSecondary, h: 20 / 14)),
            const SizedBox(height: 16),

            // Stage banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: dark ? c.surface : const Color(0xFFEEE2BE),
                borderRadius: BorderRadius.circular(12),
                border: dark ? Border.all(color: const Color(0x66FDF1CC)) : null,
                boxShadow: const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: dark ? c.chipBg : const Color(0xCCFFFFFF),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.shield_outlined, size: 18, color: dark ? const Color(0xFFFDF1CC) : Colors.black),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 4,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(color: ink.filled, borderRadius: BorderRadius.circular(9999)),
                              child: Text('Stage 2 Protocol',
                                  style: AppText.body(11, ink.onFilled, w: FontWeight.w600, ls: 0.33, h: 14 / 11)),
                            ),
                            Text('Daily Evening Log',
                                style: AppText.body(11, dark ? const Color(0xFFFDF1CC) : const Color(0xFF211B05),
                                    w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text('Consistent logs keep your neural drift alerts and burnout projections calibrated.',
                            style: AppText.body(12, dark ? c.textSoft : const Color(0xFF4E472C), h: 16.5 / 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Sleep
            LogCard(
              icon: Icons.bedtime_outlined,
              iconBg: const Color(0xFFDAE2FF),
              title: 'Sleep Last Night',
              trailing: Text('Goal: 7.5 hrs',
                  style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              children: [
                NumberStepper(
                  value: s.sleepHours.toStringAsFixed(1),
                  unit: 'hrs',
                  onMinus: () => n.setSleep(s.sleepHours - 0.5),
                  onPlus: () => n.setSleep(s.sleepHours + 0.5),
                ),
                PresetChips(
                  labels: _presetLabels,
                  selected: presetIdx,
                  onTap: (i) => n.setSleep(_presets[i]),
                ),
                if (deficit > 0)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: dark ? const Color(0x26FF8A8A) : const Color(0xFFFFDAD6),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, size: 14, color: p.riskStripFg),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '$deficitLabel Sleep Deficit (-${deficit.toStringAsFixed(1)} hr vs weekly baseline)',
                            style: AppText.body(12, p.riskStripFg, w: FontWeight.w500, ls: 0.24, h: 16 / 12),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),

            // Study
            LogCard(
              icon: Icons.menu_book_outlined,
              iconBg: const Color(0xFFEEE2BE),
              title: 'Study Hours Today',
              trailing: Text('Logged on timer',
                  style: AppText.body(11, c.link, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              children: [
                NumberStepper(
                  value: s.studyHours.toStringAsFixed(1),
                  unit: 'hrs',
                  onMinus: () => n.setStudy(s.studyHours - 0.5),
                  onPlus: () => n.setStudy(s.studyHours + 0.5),
                ),
                Row(
                  children: [
                    Expanded(child: MiniStat(label: 'Deep Focus', value: '${s.deepFocusHours} hrs')),
                    const SizedBox(width: 8),
                    Expanded(child: MiniStat(label: 'Lectures / Prep', value: '${s.prepHours} hrs')),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Tasks
            LogCard(
              icon: Icons.task_alt,
              iconBg: const Color(0xFFB1C5FF),
              title: 'Completed Tasks',
              trailing: over > 0
                  ? Text('+$over above threshold',
                  style: AppText.body(11, p.risk, w: FontWeight.w500, ls: 0.33, h: 14 / 11))
                  : const SizedBox.shrink(),
              children: [
                NumberStepper(
                  value: '${s.tasks}',
                  unit: 'tasks',
                  onMinus: () => n.setTasks(s.tasks - 1),
                  onPlus: () => n.setTasks(s.tasks + 1),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    children: [
                      Icon(Icons.lightbulb_outline, size: 14, color: c.textSecondary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text('Optimal sustained limit: 5 intensive sessions/day.',
                            style: AppText.body(12, c.textSecondary, h: 18 / 12)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Energy
            LogCard(
              icon: Icons.bolt,
              iconBg: c.pill,
              title: 'Energy at End of Day',
              trailing: Text(_energyLabels[s.energy],
                  style: AppText.body(12, c.link, w: FontWeight.w600, ls: 0.24, h: 16 / 12)),
              children: [
                Row(
                  children: [
                    for (var i = 0; i < 5; i++) ...[
                      Expanded(
                        child: GestureDetector(
                          onTap: () => n.setEnergy(i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 150),
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              color: i == s.energy ? ink.filled : ink.soft,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              children: [
                                Icon(_energyIcons[i], size: 16, color: i == s.energy ? ink.onFilled : ink.onSoft),
                                const SizedBox(height: 4),
                                Text(_energyLabels[i],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppText.body(10, i == s.energy ? ink.onFilled : ink.onSoft,
                                        w: FontWeight.w500, ls: 0.2, h: 14 / 10)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      if (i != 4) const SizedBox(width: 4),
                    ],
                  ],
                ),
              ],
            ),
            const SizedBox(height: 28),

            // CTA
            GestureDetector(
              onTap: _saving ? null : _save,
              child: Container(
                height: 56,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: ink.filled,
                  borderRadius: BorderRadius.circular(9999),
                  boxShadow: const [
                    BoxShadow(color: Color(0x1A000000), offset: Offset(0, 4), blurRadius: 6, spreadRadius: -1),
                  ],
                ),
                child: Center(
                  child: _saving
                      ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: ink.onFilled))
                      : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Save Daily Check-In',
                          style: AppText.body(14, ink.onFilled, w: FontWeight.w600, ls: 0.14, h: 20 / 14)),
                      const SizedBox(width: 8),
                      Icon(Icons.check_circle_outline, size: 16, color: ink.onFilled),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.tune, size: 12, color: c.textSecondary),
                const SizedBox(width: 4),
                Text('Updates your 48-hour burnout forecast instantly',
                    style: AppText.body(11, c.textSecondary, w: FontWeight.w500, ls: 0.33, h: 14 / 11)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}