import 'dart:async';

import 'package:app/config/app_info.dart';
import 'package:app/config/di.dart';
import 'package:app/domain/models/app_settings.dart';
import 'package:app/l10n/l10n.dart';
import 'package:app/routing/router.dart';
import 'package:app/ui/compare/bloc/compare_cubit.dart';
import 'package:app/ui/core/bloc/connectivity_cubit.dart';
import 'package:app/ui/core/theme/app_theme.dart';
import 'package:app/ui/core/widgets/offline_banner.dart';
import 'package:app/ui/promotions/bloc/promotions_cubit.dart';
import 'package:app/ui/settings/bloc/settings_cubit.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({
    this.initialSettings = const AppSettings(),
    this.info = const AppInfo(),
    super.key,
  });

  /// Read before the first frame, see `main`.
  final AppSettings initialSettings;
  final AppInfo info;

  @override
  Widget build(BuildContext context) => RepositoryProvider.value(
    value: info,
    child: MultiBlocProvider(
      // App-wide state lives above the router, so every tab and the
      // details screen see the same compare list.
      providers: [
        BlocProvider(create: (_) => SettingsCubit(getIt(), initialSettings)),
        BlocProvider(
          create: (_) {
            final cubit = ConnectivityCubit(getIt());
            unawaited(cubit.start());
            return cubit;
          },
        ),
        BlocProvider(
          create: (_) {
            final cubit = PromotionsCubit(getIt());
            unawaited(cubit.load());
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
            final cubit = WatchlistCubit(
              getIt(),
              getIt(),
              getIt(),
              minSavingEur: initialSettings.minSavingEur,
            );
            unawaited(cubit.load());
            return cubit;
          },
        ),
      ],
      child: BlocConsumer<SettingsCubit, AppSettings>(
        listenWhen: (prev, curr) => prev.minSavingEur != curr.minSavingEur,
        listener: (context, settings) => context
            .read<WatchlistCubit>()
            .minSavingChanged(settings.minSavingEur),
        buildWhen: (prev, curr) => prev.languageCode != curr.languageCode,
        builder: (context, settings) => _app(settings.languageCode),
      ),
    ),
  );

  Widget _app(String? languageCode) => MaterialApp.router(
    onGenerateTitle: (context) => context.l10n.appTitle,
    theme: AppTheme.theme,
    themeMode: ThemeMode.light, // one palette, never the system's
    locale: languageCode == null ? null : Locale(languageCode),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    localeResolutionCallback: (locale, supported) => supported.firstWhere(
      (l) => l.languageCode == locale?.languageCode,
      orElse: () => const Locale('de'),
    ),
    routerConfig: router,
    builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: OfflineBanner(child: child ?? const SizedBox.shrink()),
    ),
    debugShowCheckedModeBanner: false,
  );
}
