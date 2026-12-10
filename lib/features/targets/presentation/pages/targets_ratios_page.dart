import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../providers/targets_provider.dart';
import '../widgets/metric_cards.dart';
import '../widgets/targets_top_section.dart';

class TargetsRatiosPage extends ConsumerWidget {
  const TargetsRatiosPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(targetsProvider);
    final range = ref.watch(timeRangeProvider);

    return Scaffold(
      appBar: AppTopBar(title: 'Targets / Metrics', onProfile: () => context.push(Routes.profile)),
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => const Center(child: Text('Something went wrong')),
        data: (d) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            children: [
              TargetsHeader(offTarget: d.offTarget),
              const SizedBox(height: 16),
              TimeRangeTabs(index: range, onChanged: ref.read(timeRangeProvider.notifier).set),
              const SizedBox(height: 16),
              ForecastBanner(data: d),
              const SizedBox(height: 16),
              StudySleepCard(m: d.studySleep),
              const SizedBox(height: 16),
              TaskDensityCard(m: d.taskDensity),
              const SizedBox(height: 16),
              RecoveryCard(m: d.recovery),
              const SizedBox(height: 16),
              SleepRegularityCard(m: d.sleepRegularity),
              const SizedBox(height: 16),
              PeerCohortCard(body: d.peerBody),
            ],
          ),
        ),
      ),
    );
  }
}