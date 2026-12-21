import 'package:app/routing/routes.dart';
import 'package:app/ui/car_details/view/car_details_screen.dart';
import 'package:app/ui/compare/view/compare_screen.dart';
import 'package:app/ui/core/widgets/app_shell.dart';
import 'package:app/ui/promotions/view/promotion_story_screen.dart';
import 'package:app/ui/search/view/search_screen.dart';
import 'package:app/ui/settings/view/settings_screen.dart';
import 'package:app/ui/watchlist/view/watchlist_screen.dart';
import 'package:app/ui/welcome/view/welcome_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

/// App router: 4 tabs with independent stacks; details, promotion stories
/// and the start screen open above them.
final router = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: Routes.search,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AppShell(navigationShell: shell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.search,
              builder: (context, state) => const SearchScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.compare,
              builder: (context, state) => const CompareScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.watchlist,
              builder: (context, state) => const WatchlistScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.settings,
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: Routes.welcome,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: Routes.promotionPattern,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) =>
          PromotionStoryScreen(initialId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: Routes.carDetailsPattern,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) =>
          CarDetailsScreen(carId: state.pathParameters['id']!),
    ),
  ],
);
