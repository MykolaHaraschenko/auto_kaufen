import 'package:app/l10n/l10n.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Scaffold with bottom navigation (phone) or side rail (≥ 600 dp).
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _onSelect(int index) => navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final compareCount = context.select<CompareCubit, int>(
      (c) => c.state.count,
    );
    final hasUnread = context.select<WatchlistCubit, bool>(
      (c) => c.state.hasUnread,
    );
    final destinations = [
      (icon: const Icon(Icons.search_rounded), label: l10n.navSearch),
      (
        icon: Badge(
          label: Text('$compareCount'),
          isLabelVisible: compareCount > 0,
          child: const Icon(Icons.compare_arrows_rounded),
        ),
        label: l10n.navCompare,
      ),
      (
        // Plain dot: some watched price changed since last seen.
        icon: Badge(
          isLabelVisible: hasUnread,
          child: const Icon(Icons.notifications_outlined),
        ),
        label: l10n.navWatchlist,
      ),
      (icon: const Icon(Icons.settings_outlined), label: l10n.navSettings),
    ];

    final isWide = MediaQuery.sizeOf(context).width >= 600;

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: _onSelect,
              labelType: NavigationRailLabelType.all,
              destinations: [
                for (final d in destinations)
                  NavigationRailDestination(
                    icon: d.icon,
                    label: Text(d.label),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: _onSelect,
          destinations: [
            for (final d in destinations)
              NavigationDestination(icon: d.icon, label: d.label),
          ],
        ),
      ),
    );
  }
}
