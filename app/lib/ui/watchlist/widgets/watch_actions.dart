import 'package:app/domain/models/car.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

/// Bell on the card and «Preisalarm aktivieren» on the details screen.
///
/// The first time ever, the explanation sheet comes first; closing it
/// without «Weiter» subscribes to nothing.
Future<void> toggleWatch(BuildContext context, Car car) async {
  final l10n = context.l10n;
  final cubit = context.read<WatchlistCubit>();
  final messenger = ScaffoldMessenger.of(context);

  void show(String text, {SnackBarAction? action}) => messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text), action: action));

  if (cubit.isWatched(car.id)) {
    final removed = await cubit.unsubscribe(car.id);
    if (removed == null) return show(l10n.actionFailed);
    return show(
      l10n.priceAlertEnded,
      action: SnackBarAction(
        label: l10n.undo,
        onPressed: () => cubit.restore(removed, car: car),
      ),
    );
  }

  if (await cubit.needsExplanation()) {
    if (!context.mounted) return;
    final confirmed = await showPriceAlertExplanation(context);
    if (confirmed != true) return;
    await cubit.explanationAccepted();
  }

  final ok = await cubit.subscribe(car);
  show(ok ? l10n.priceAlertActivated : l10n.actionFailed);
}

/// «Wir benachrichtigen dich, sobald …» + Abbrechen / Weiter.
Future<bool?> showPriceAlertExplanation(BuildContext context) =>
    showModalBottomSheet<bool>(
      context: context,
      useRootNavigator: true,
      showDragHandle: true,
      builder: (context) {
        final l10n = context.l10n;
        final theme = Theme.of(context);
        // Scrolls on small phones with large text.
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.notifications_active_rounded,
                  size: 40,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(l10n.priceAlertTitle, style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  l10n.priceAlertExplanation,
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                Row(
                  spacing: 12,
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text(l10n.cancel),
                      ),
                    ),
                    Expanded(
                      child: FilledButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text(l10n.continueLabel),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
