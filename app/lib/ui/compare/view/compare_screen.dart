import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/ui/compare/widgets/compare_table.dart';
import 'package:app/ui/core/widgets/screen_header.dart';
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
    final hasCars = state.status == CompareStatus.ready && state.count > 0;
    final hasTable = state.status == CompareStatus.ready && state.count >= 2;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: l10n.navCompare,
              subtitle: hasCars
                  ? l10n.compareSubtitle(state.count, CompareCubit.maxCars)
                  : null,
              trailing: hasTable
                  ? _DifferencesSwitch(
                      value: state.onlyDifferences,
                      onChanged: (v) => cubit.onlyDifferencesChanged(value: v),
                    )
                  : null,
            ),
            Expanded(
              child: switch (state.status) {
                CompareStatus.loading => const _CompareSkeleton(),
                CompareStatus.failure => StateView(
                  icon: Icons.error_outline_rounded,
                  message: l10n.actionFailed,
                  actionLabel: l10n.retry,
                  onAction: cubit.load,
                ),
                CompareStatus.ready when !hasTable => StateView(
                  icon: Icons.compare_arrows_rounded,
                  message: l10n.compareEmpty,
                  actionLabel: l10n.toSearch,
                  onAction: () => context.go(Routes.search),
                ),
                CompareStatus.ready => ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  children: [
                    Card(
                      clipBehavior: Clip.antiAlias,
                      child: CompareTable(
                        cars: state.cars,
                        onlyDifferences: state.onlyDifferences,
                        onRemove: cubit.remove,
                        onOpen: (id) => context.push(Routes.carDetails(id)),
                      ),
                    ),
                  ],
                ),
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// «Nur Unterschiede»; the label can be tapped too.
class _DifferencesSwitch extends StatelessWidget {
  const _DifferencesSwitch({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => onChanged(!value),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: [
          Flexible(
            child: Text(
              context.l10n.onlyDifferences,
              style: Theme.of(context).textTheme.labelLarge,
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    ),
  );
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
