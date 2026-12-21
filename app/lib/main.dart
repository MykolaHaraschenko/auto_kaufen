import 'package:app/app.dart';
import 'package:app/config/app_info.dart';
import 'package:app/config/di.dart';
import 'package:app/domain/models/app_settings.dart';
import 'package:app/domain/repositories/settings_store.dart';
import 'package:app/routing/router.dart';
import 'package:app/routing/routes.dart';
import 'package:app/ui/core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('de_DE'); // для дат 12.11.2026
  configureDependencies();
  final (settings, info, _) = await (
    _readSettings(),
    _readAppInfo(),
    _loadFonts(),
  ).wait;
  showWelcomeOnFirstStart(settings);
  runApp(App(initialSettings: settings, info: info));
}

/// Opens the start screen until it was closed once. A shared link
/// (web, `/car/…`) goes straight to its page.
void showWelcomeOnFirstStart(AppSettings settings) {
  if (settings.welcomeSeen) return;
  final path = router.routeInformationProvider.value.uri.path;
  if (path.isEmpty || path == '/' || path == Routes.search) {
    router.go(Routes.welcome);
  }
}

/// The app must start even when the storage is broken.
Future<AppSettings> _readSettings() async {
  try {
    return await getIt<SettingsStore>().read();
  } on Object {
    return const AppSettings();
  }
}

/// Labels measured before the font arrives would be cut off. Offline the
/// app starts with the fallback font after a moment.
Future<void> _loadFonts() async {
  try {
    // Building the theme requests the fonts.
    await GoogleFonts.pendingFonts([
      AppTheme.theme,
    ]).timeout(const Duration(seconds: 2));
  } on Object {
    // The fallback font is good enough.
  }
}

Future<AppInfo> _readAppInfo() async {
  try {
    return AppInfo(version: (await PackageInfo.fromPlatform()).version);
  } on Object {
    return const AppInfo();
  }
}
