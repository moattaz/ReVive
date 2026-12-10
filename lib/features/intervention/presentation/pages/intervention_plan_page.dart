import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../providers/intervention_provider.dart';
import '../widgets/filter_tabs.dart';
import '../widgets/guideline_card.dart';
import '../widgets/plan_banner.dart';
import '../widgets/progress_status_bar.dart';
import '../widgets/science_note_card.dart';

class InterventionPlanPage extends ConsumerWidget {
  const InterventionPlanPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(planProvider);
    final notifier = ref.read(planProvider.notifier);

    return Scaffold(
      appBar: AppTopBar(title: 'Plan / Interventions', onProfile: () => context.push(Routes.profile)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => const Center(child: Text('Something went wrong')),
        data: (s) => Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(top: 16, bottom: 120),
              child: Column(
                children: [
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: PlanBanner()),
                  const SizedBox(height: 12),
                  FilterTabs(state: s, onChanged: notifier.setFilter),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        for (final g in s.visible) ...[
                          GuidelineCard(g: g, onToggle: () => notifier.toggle(g.id)),
                          const SizedBox(height: 12),
                        ],
                        const SizedBox(height: 4),
                        const ScienceNoteCard(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 16,
              child: ProgressStatusBar(
                completed: s.completed,
                total: s.items.length,
                percent: s.percent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}