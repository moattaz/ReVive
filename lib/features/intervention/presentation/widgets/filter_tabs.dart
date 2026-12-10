import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text.dart';
import '../../domain/entities/guideline.dart';
import '../providers/intervention_provider.dart';

class FilterTabs extends StatelessWidget {
  final PlanState state;
  final ValueChanged<GuidelineFilter> onChanged;
  const FilterTabs({super.key, required this.state, required this.onChanged});

  static const _labels = {
    GuidelineFilter.all: 'All',
    GuidelineFilter.sleep: 'Sleep',
    GuidelineFilter.pacing: 'Pacing',
    GuidelineFilter.rest: 'Rest & Reset',
  };

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final dark = context.isDark;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Row(
        children: [
          for (final f in GuidelineFilter.values) ...[
            GestureDetector(
              onTap: () => onChanged(f),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: f == state.filter
                      ? (dark ? const Color(0xFFFDF1CC) : c.primary)
                      : (dark ? c.surface : c.surfaceVariant),
                  borderRadius: BorderRadius.circular(9999),
                  border: dark && f != state.filter ? Border.all(color: c.border) : null,
                  boxShadow: f == state.filter
                      ? const [BoxShadow(color: Color(0x0D000000), offset: Offset(0, 1), blurRadius: 1)]
                      : null,
                ),
                child: Text(
                  '${_labels[f]} (${state.count(f)})',
                  style: AppText.body(
                    12,
                    f == state.filter
                        ? (dark ? const Color(0xFF010736) : Colors.white)
                        : c.textSecondary,
                    w: FontWeight.w500,
                    ls: 0.24,
                    h: 16 / 12,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}