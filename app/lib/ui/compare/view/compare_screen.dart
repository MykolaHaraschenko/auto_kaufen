import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/ui/compare/widgets/compare_table.dart';
import 'package:app/ui/core/widgets/skeleton.dart';
import 'package:app/ui/core/widgets/state_views.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Reads the global [CompareCubit] (provided in `app.dart`).
class CompareScreen extends StatelessWidget {
  const CompareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<CompareCubit>().state;
    final cubit = context.read<CompareCubit>();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.navCompare),
            if (state.status == CompareStatus.ready && state.count > 0)
              Text(
                l10n.compareSubtitle(state.count, CompareCubit.maxCars),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
      ),
      body: switch (state.status) {
        CompareStatus.loading => const _CompareSkeleton(),
        CompareStatus.failure => StateView(
            icon: Icons.error_outline_rounded,
            message: l10n.actionFailed,
            actionLabel: l10n.retry,
            onAction: cubit.load,
          ),
        CompareStatus.ready when state.count < 2 => StateView(
            icon: Icons.compare_arrows_rounded,
            message: l10n.compareEmpty,
            actionLabel: l10n.toSearch,
            onAction: () => context.go(Routes.search),
          ),
        CompareStatus.ready => ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              SwitchListTile(
                title: Text(l10n.onlyDifferences),
                value: state.onlyDifferences,
                onChanged: (v) => cubit.onlyDifferencesChanged(value: v),
              ),
              const Divider(height: 1),
              CompareTable(
                cars: state.cars,
                onlyDifferences: state.onlyDifferences,
                onRemove: cubit.remove,
                onOpen: (id) => context.push(Routes.carDetails(id)),
              ),
            ],
          ),
      },
    );
  }
}

class _CompareSkeleton extends StatelessWidget {
  const _CompareSkeleton();

  @override
  Widget build(BuildContext context) => Skeleton(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 12,
            children: [
              const Row(
                spacing: 12,
                children: [
                  SizedBox(width: 96),
                  Expanded(child: SkeletonBox(height: 120, radius: 12)),
                  Expanded(child: SkeletonBox(height: 120, radius: 12)),
                ],
              ),
              for (var i = 0; i < 6; i++) const SkeletonBox(height: 40),
            ],
          ),
        ),
      );
}
