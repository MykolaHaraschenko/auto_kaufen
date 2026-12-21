import 'package:app/data/repositories/car_repository_api.dart';
import 'package:app/data/repositories/compare_store_prefs.dart';
import 'package:app/data/repositories/promotion_repository_api.dart';
import 'package:app/data/repositories/settings_store_prefs.dart';
import 'package:app/data/repositories/watchlist_store_prefs.dart';
import 'package:app/data/services/api_client.dart';
import 'package:app/data/services/connectivity_service_plus.dart';
import 'package:app/data/services/stub_notification_permission_service.dart';
import 'package:app/data/services/url_launcher_call_service.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/domain/repositories/compare_store.dart';
import 'package:app/domain/repositories/promotion_repository.dart';
import 'package:app/domain/repositories/settings_store.dart';
import 'package:app/domain/repositories/watchlist_store.dart';
import 'package:app/domain/services/call_service.dart';
import 'package:app/domain/services/connectivity_service.dart';
import 'package:app/domain/services/notification_permission_service.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

/// Go API address, set with `--dart-define=API_BASE_URL=…`:
/// - Android emulator: `http://10.0.2.2:8080` (the host machine)
/// - iOS simulator, web, desktop: `http://localhost:8080` (default)
/// - real device: `http://<LAN-IP of your PC>:8080`
const _baseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://localhost:8080',
);

/// Registers all dependencies. Call once in `main()` before `runApp`.
void configureDependencies() {
  getIt
    ..registerLazySingleton(() => ApiClient(baseUrl: _baseUrl))
    ..registerLazySingleton<CarRepository>(
      () => CarRepositoryApi(getIt()),
    )
    ..registerLazySingleton<PromotionRepository>(
      () => PromotionRepositoryApi(getIt()),
    )
    ..registerLazySingleton(SharedPreferencesAsync.new)
    ..registerLazySingleton<SettingsStore>(() => SettingsStorePrefs(getIt()))
    ..registerLazySingleton<CallService>(UrlLauncherCallService.new)
    ..registerLazySingleton<CompareStore>(() => CompareStorePrefs(getIt()))
    ..registerLazySingleton<WatchlistStore>(
      () => WatchlistStorePrefs(getIt()),
    )
    ..registerLazySingleton<NotificationPermissionService>(
      () => StubNotificationPermissionService(getIt()),
    )
    ..registerLazySingleton<ConnectivityService>(ConnectivityServicePlus.new);
}
