import 'package:app/domain/models/car.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Adds [car] to the compare list or removes it, with the SnackBar.
/// Used by the search card and the details screen.
void toggleCompare(BuildContext context, Car car) {
  final l10n = context.l10n;
  final cubit = context.read<CompareCubit>();
  final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();

  if (cubit.contains(car.id)) {
    cubit.remove(car.id);
    messenger.showSnackBar(
      SnackBar(
        content: Text(l10n.compareRemoved),
        action: SnackBarAction(
          label: l10n.undo,
          onPressed: () => cubit.add(car),
        ),
      ),
    );
    return;
  }

  final router = GoRouter.of(context);
  final text = switch (cubit.add(car)) {
    CompareAdded(:final count) => l10n.compareAdded(
      count,
      CompareCubit.maxCars,
    ),
    CompareAlreadyAdded() => l10n.compareAlreadyAdded,
    CompareLimitReached() => l10n.compareLimitReached(CompareCubit.maxCars),
  };
  messenger.showSnackBar(
    SnackBar(
      content: Text(text),
      action: SnackBarAction(
        label: l10n.view,
        onPressed: () => router.go(Routes.compare),
      ),
    ),
  );
}
