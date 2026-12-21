import 'package:app/config/di.dart';
import 'package:app/domain/models/app_settings.dart';
import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/paged.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/models/watchlist_entry.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/domain/repositories/compare_store.dart';
import 'package:app/domain/repositories/promotion_repository.dart';
import 'package:app/domain/repositories/settings_store.dart';
import 'package:app/domain/repositories/watchlist_store.dart';
import 'package:app/domain/services/call_service.dart';
import 'package:app/domain/services/connectivity_service.dart';
import 'package:app/domain/services/notification_permission_service.dart';
import 'package:mocktail/mocktail.dart';

class MockCarRepository extends Mock implements CarRepository;

class MockCompareStore extends Mock implements CompareStore;

class MockWatchlistStore extends Mock implements WatchlistStore;

class MockPromotionRepository extends Mock implements PromotionRepository;

class MockSettingsStore extends Mock implements SettingsStore;

class MockCallService extends Mock implements CallService;

class MockPermission extends Mock implements NotificationPermissionService;

class MockConnectivity extends Mock implements ConnectivityService;

/// Mocks registered in get_it for widget tests of the whole app.
class AppFakes {
  AppFakes(
    this.repo,
    this.compareStore,
    this.watchlistStore,
    this.permission,
    this.connectivity,
    this.promotions,
    this.settingsStore,
    this.calls,
  );

  final MockCarRepository repo;
  final MockCompareStore compareStore;
  final MockWatchlistStore watchlistStore;
  final MockPermission permission;
  final MockConnectivity connectivity;
  final MockPromotionRepository promotions;
  final MockSettingsStore settingsStore;
  final MockCallService calls;
}

void registerFallbacks() {
  registerFallbackValue(const SearchFilter());
  registerFallbackValue(const AppSettings());
  registerFallbackValue(<Car>[]);
  registerFallbackValue(<WatchlistEntry>[]);
}

/// Empty search result, empty compare list and watchlist.
AppFakes registerFakes() {
  final repo = MockCarRepository();
  when(
    () => repo.search(
      any(),
      page: any(named: 'page'),
      pageSize: any(named: 'pageSize'),
    ),
  ).thenAnswer(
    (_) async => const Paged(items: [], total: 0, page: 1, hasMore: false),
  );
  final compareStore = MockCompareStore();
  when(compareStore.read).thenAnswer((_) async => []);
  when(() => compareStore.write(any())).thenAnswer((_) async {});
  final watchlistStore = MockWatchlistStore();
  when(watchlistStore.read).thenAnswer((_) async => []);
  when(() => watchlistStore.write(any())).thenAnswer((_) async {});
  final permission = MockPermission();
  when(permission.isGranted).thenAnswer((_) async => true);
  final connectivity = MockConnectivity();
  when(connectivity.isOnline).thenAnswer((_) async => true);
  when(
    () => connectivity.onlineChanges,
  ).thenAnswer((_) => const Stream.empty());

  final promotions = MockPromotionRepository();
  when(promotions.list).thenAnswer((_) async => []);
  final settingsStore = MockSettingsStore();
  when(() => settingsStore.write(any())).thenAnswer((_) async {});
  final calls = MockCallService();
  when(() => calls.call(any())).thenAnswer((_) async => true);

  getIt
    ..registerSingleton<CarRepository>(repo)
    ..registerSingleton<CompareStore>(compareStore)
    ..registerSingleton<WatchlistStore>(watchlistStore)
    ..registerSingleton<NotificationPermissionService>(permission)
    ..registerSingleton<ConnectivityService>(connectivity)
    ..registerSingleton<PromotionRepository>(promotions)
    ..registerSingleton<SettingsStore>(settingsStore)
    ..registerSingleton<CallService>(calls);
  return AppFakes(
    repo,
    compareStore,
    watchlistStore,
    permission,
    connectivity,
    promotions,
    settingsStore,
    calls,
  );
}

Future<void> resetFakes() => getIt.reset();
