import 'package:app/domain/models/watchlist_entry.dart';
import 'package:app/ui/watchlist/bloc/watchlist_cubit.dart';
import 'package:app/utils/app_exception.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/app_harness.dart';
import '../../../helpers/fixtures.dart';

void main() {
  late MockCarRepository repo;
  late MockWatchlistStore store;
  late MockPermission permission;

  final now = DateTime(2026, 12, 20);
  final golf = testCar();
  final audi = testCar(id: '2', make: 'Audi', priceEur: 22300, isSold: true);

  WatchlistEntry entry(String id, int price, {int day = 1}) => WatchlistEntry(
        carId: id,
        priceAtSubscribeEur: price,
        subscribedAt: DateTime(2026, 12, day),
        lastSeenPriceEur: price,
      );

  setUpAll(registerFallbacks);

  setUp(() {
    repo = MockCarRepository();
    store = MockWatchlistStore();
    permission = MockPermission();
    when(() => store.write(any())).thenAnswer((_) async {});
    when(permission.isGranted).thenAnswer((_) async => true);
  });

  WatchlistCubit build() =>
      WatchlistCubit(repo, store, permission, now: () => now);

  group('load', () {
    blocTest<WatchlistCubit, WatchlistState>(
      'loads entries and current cars; sold last, unread on change',
      build: () {
        when(store.read).thenAnswer(
          (_) async => [entry('1', 19790), entry('2', 22300, day: 2)],
        );
        when(() => repo.getById('1')).thenAnswer((_) async => golf);
        when(() => repo.getById('2')).thenAnswer((_) async => audi);
        return build();
      },
      act: (c) => c.load(),
      verify: (c) {
        final items = c.state.items;
        expect(c.state.status, WatchlistStatus.success);
        expect(items.map((i) => i.car.id), ['1', '2']); // sold last
        expect(items.first.changeSinceSubscribeEur, -800);
        expect(items.first.isUnread, isTrue);
        expect(items.last.isUnread, isTrue); // became sold
        expect(c.state.hasUnread, isTrue);
      },
    );

    blocTest<WatchlistCubit, WatchlistState>(
      'removed listing (404) is skipped, not an error',
      build: () {
        when(store.read).thenAnswer((_) async => [entry('1', 18990)]);
        when(() => repo.getById('1'))
            .thenAnswer((_) async => throw const NotFoundException());
        return build();
      },
      act: (c) => c.load(),
      verify: (c) {
        expect(c.state.status, WatchlistStatus.success);
        expect(c.state.items, isEmpty);
      },
    );

    blocTest<WatchlistCubit, WatchlistState>(
      'network error → failure',
      build: () {
        when(store.read).thenAnswer((_) async => [entry('1', 18990)]);
        when(() => repo.getById('1'))
            .thenAnswer((_) async => throw const NetworkException());
        return build();
      },
      act: (c) => c.load(),
      verify: (c) => expect(c.state.status, WatchlistStatus.failure),
    );

    blocTest<WatchlistCubit, WatchlistState>(
      'permission not granted is exposed for the banner',
      build: () {
        when(store.read).thenAnswer((_) async => []);
        when(permission.isGranted).thenAnswer((_) async => false);
        return build();
      },
      act: (c) => c.load(),
      verify: (c) => expect(c.state.permissionGranted, isFalse),
    );
  });

  test('minimum saving hides small drops, but never a sale', () async {
    when(store.read).thenAnswer((_) async => [entry('1', 19790)]); // −800 €
    when(() => repo.getById('1')).thenAnswer((_) async => golf);
    final cubit = build();
    await cubit.load();
    expect(cubit.state.hasUnread, isTrue);
    cubit.minSavingChanged(1000);
    expect(cubit.state.hasUnread, isFalse);
    cubit.minSavingChanged(500);
    expect(cubit.state.hasUnread, isTrue);

    when(store.read).thenAnswer((_) async => [entry('2', 22300)]);
    when(() => repo.getById('2')).thenAnswer((_) async => audi);
    cubit.minSavingChanged(1000);
    await cubit.load();
    expect(cubit.state.hasUnread, isTrue);
  });

  test('enableNotifications opens the system page when refused', () async {
    when(permission.request).thenAnswer((_) async => false);
    when(permission.openSettings).thenAnswer((_) async {});
    when(permission.isGranted).thenAnswer((_) async => false);
    final cubit = build();
    await cubit.enableNotifications();
    verify(permission.openSettings).called(1);
    expect(cubit.state.permissionGranted, isFalse);

    when(permission.request).thenAnswer((_) async => true);
    await cubit.enableNotifications();
    expect(cubit.state.permissionGranted, isTrue);
  });

  test('subscribe saves price and date; unsubscribe + restore', () async {
    final cubit = build();
    expect(await cubit.subscribe(golf), isTrue);
    expect(cubit.isWatched('1'), isTrue);
    expect(
      cubit.state.entries.single,
      WatchlistEntry(
        carId: '1',
        priceAtSubscribeEur: 18990,
        subscribedAt: now,
        lastSeenPriceEur: 18990,
      ),
    );
    expect(cubit.state.hasUnread, isFalse);

    final removed = await cubit.unsubscribe('1');
    expect(removed, isNotNull);
    expect(cubit.isWatched('1'), isFalse);

    await cubit.restore(removed!);
    expect(cubit.isWatched('1'), isTrue);
    verify(() => store.write(any())).called(3);
  });

  test('store failure rolls back and reports false', () async {
    when(() => store.write(any())).thenThrow(Exception('disk full'));
    final cubit = build();
    expect(await cubit.subscribe(golf), isFalse);
    expect(cubit.isWatched('1'), isFalse);
  });

  blocTest<WatchlistCubit, WatchlistState>(
    'markSeen clears the unread dot',
    build: () {
      when(store.read).thenAnswer((_) async => [entry('1', 19790)]);
      when(() => repo.getById('1')).thenAnswer((_) async => golf);
      return build();
    },
    act: (c) async {
      await c.load();
      await c.markSeen('1');
    },
    verify: (c) {
      expect(c.state.hasUnread, isFalse);
      // Change since subscribe is still shown.
      expect(c.state.items.single.changeSinceSubscribeEur, -800);
    },
  );

  test('explanation: needed once, then permission is requested', () async {
    when(store.hasSeenExplanation).thenAnswer((_) async => false);
    when(store.markExplanationSeen).thenAnswer((_) async {});
    when(permission.request).thenAnswer((_) async => false);
    final cubit = build();
    expect(await cubit.needsExplanation(), isTrue);
    await cubit.explanationAccepted();
    verify(store.markExplanationSeen).called(1);
    expect(cubit.state.permissionGranted, isFalse);
  });
}
