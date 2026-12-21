import 'package:app/l10n/l10n.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/core/widgets/screen_header.dart';
import 'package:app/ui/core/widgets/state_views.dart';
import 'package:app/ui/settings/bloc/settings_cubit.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:app/ui/watchlist/widgets/watchlist_tile.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Reads the global [WatchlistCubit] (provided in `app.dart`).
class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final state = context.watch<WatchlistCubit>().state;
    final count = state.items.length;
    final pushOn = state.permissionGranted &&
        context.select<SettingsCubit, bool>((c) => c.state.pushEnabled);

    return Scaffold(
      // A failed refresh with alerts on screen: keep them, show a SnackBar.
      body: BlocListener<WatchlistCubit, WatchlistState>(
        listenWhen: (prev, curr) =>
            prev.status != curr.status &&
            curr.status == WatchlistStatus.failure &&
            curr.items.isNotEmpty,
        listener: (context, _) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.connectionFailed)),
        ),
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(
                title: l10n.navWatchlist,
                trailing: count == 0
                    ? null
                    : Text(
                        l10n.watchlistCount(count),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
              ),
              if (!pushOn && state.entries.isNotEmpty)
                const _PermissionBanner(),
              const Expanded(child: _Body()),
            ],
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<WatchlistCubit>().state;
    final cubit = context.read<WatchlistCubit>();
    final items = state.items;

    if (items.isNotEmpty) {
      return RefreshIndicator(
        onRefresh: cubit.load,
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, i) => WatchlistTile(
            key: ValueKey(items[i].car.id),
            item: items[i],
          ),
        ),
      );
    }

    return switch (state.status) {
      WatchlistStatus.initial || WatchlistStatus.loading => ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          itemCount: 3,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (_, _) => const WatchlistTileSkeleton(),
        ),
      WatchlistStatus.failure => StateView(
          icon: Icons.cloud_off_rounded,
          message: l10n.connectionFailed,
          actionLabel: l10n.retry,
          onAction: cubit.load,
        ),
      WatchlistStatus.success => StateView(
          icon: Icons.notifications_none_rounded,
          message: l10n.watchlistEmpty,
          actionLabel: l10n.discoverCars,
          onAction: () => context.go(Routes.search),
        ),
    };
  }
}

/// «Benachrichtigungen sind deaktiviert» + «Einstellungen öffnen».
class _PermissionBanner extends StatelessWidget {
  const _PermissionBanner();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.secondaryContainer,
      // Text on its own line, button below on the right: «Einstellungen
      // öffnen» does not fit next to the text at 360 dp / 130 %.
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              spacing: 12,
              children: [
                Icon(
                  Icons.notifications_off_outlined,
                  color: scheme.onSecondaryContainer,
                ),
                Expanded(
                  child: Text(
                    l10n.notificationsDisabled,
                    style: TextStyle(color: scheme.onSecondaryContainer),
                  ),
                ),
              ],
            ),
            TextButton(
              onPressed: () => context.go(Routes.settings),
              child: Text(l10n.openSettings),
            ),
          ],
        ),
      ),
    );
  }
}
