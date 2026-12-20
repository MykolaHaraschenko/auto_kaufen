import 'dart:async';

import 'package:app/config/di.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/routing/router.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/ui/core/bloc/connectivity_cubit.dart';
import 'package:app/ui/core/theme/app_theme.dart';
import 'package:app/ui/core/widgets/offline_banner.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
        // App-wide state lives above the router, so every tab and the
        // details screen see the same compare list.
        providers: [
          BlocProvider(
            create: (_) {
              final cubit = ConnectivityCubit(getIt());
              unawaited(cubit.start());
              return cubit;
            },
          ),
          BlocProvider(
            create: (_) {
              final cubit = CompareCubit(getIt(), getIt());
              unawaited(cubit.load());
              return cubit;
            },
          ),
          BlocProvider(
            create: (_) {
              final cubit = WatchlistCubit(getIt(), getIt(), getIt());
              unawaited(cubit.load());
              return cubit;
            },
          ),
        ],
        child: MaterialApp.router(
          onGenerateTitle: (context) => context.l10n.appTitle,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          localeResolutionCallback: (locale, supported) => supported.firstWhere(
            (l) => l.languageCode == locale?.languageCode,
            orElse: () => const Locale('de'),
          ),
          routerConfig: router,
          builder: (context, child) =>
              OfflineBanner(child: child ?? const SizedBox.shrink()),
          debugShowCheckedModeBanner: false,
        ),
      );
}
