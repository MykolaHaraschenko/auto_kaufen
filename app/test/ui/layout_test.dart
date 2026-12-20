import 'package:app/app.dart';
import 'package:app/domain/models/paged.dart';
import 'package:app/domain/models/price_point.dart';
import 'package:app/domain/models/watchlist_entry.dart';
import 'package:app/routing/router.dart';
import 'package:app/routing/routes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/app_harness.dart';
import '../helpers/fixtures.dart';

/// Every screen at the smallest phone width with 130 % text. A RenderFlex
/// overflow fails the test, so clipped German words show up here.
void main() {
  late AppFakes fakes;

  final golf = testCar(
    variant: '1.5 TSI Comfortline DSG',
    previousPriceEur: 20190,
  );
  final octavia = testCar(
    id: '2',
    make: 'Škoda',
    model: 'Octavia Combi',
    variant: '2.0 TDI Style',
    priceEur: 21450,
    year: 2020,
    powerPs: 150,
  );
  final audi = testCar(
    id: '3',
    make: 'Audi',
    model: 'A3 Sportback',
    variant: '35 TFSI',
    priceEur: 22300,
    isSold: true,
  );
  final cars = [golf, octavia, audi];

  setUpAll(() async {
    registerFallbacks();
    await initializeDateFormatting('de_DE');
  });

  setUp(() {
    fakes = registerFakes();
    when(
      () => fakes.repo.search(
        any(),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
      ),
    ).thenAnswer(
      (_) async => Paged(items: cars, total: 3, page: 1, hasMore: false),
    );
    for (final c in cars) {
      when(() => fakes.repo.getById(c.id)).thenAnswer((_) async => c);
      when(() => fakes.repo.priceHistory(c.id)).thenAnswer(
        (_) async => [
          for (var d = 60; d >= 0; d -= 10)
            PricePoint(
              date: DateTime.now().subtract(Duration(days: d)),
              priceEur: c.priceEur + d * 20,
            ),
        ],
      );
    }
    when(() => fakes.repo.count(any())).thenAnswer((_) async => 128);
  });

  tearDown(resetFakes);

  Future<void> pumpApp(
    WidgetTester tester, {
    String location = Routes.search,
    double width = 360,
  }) async {
    tester.view
      ..physicalSize = Size(width * 3, 780 * 3)
      ..devicePixelRatio = 3;
    tester.platformDispatcher
      ..textScaleFactorTestValue = 1.3
      ..localesTestValue = const [Locale('de')];
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    router.go(Routes.search); // router is global: start clean
    await tester.pumpWidget(const App());
    await tester.pump();
    if (location != Routes.search) router.go(location);
    // Shimmer and spinners never settle: pump a fixed time instead.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  testWidgets('search list with card buttons', (tester) async {
    await pumpApp(tester);
    expect(find.text(golf.title), findsOneWidget);
    expect(find.byTooltip('Zum Vergleich hinzufügen'), findsWidgets);
    expect(find.byTooltip('Preisalarm aktivieren'), findsWidgets);
  });

  testWidgets('search grid at 800 dp', (tester) async {
    await pumpApp(tester, width: 800);
    expect(find.text(golf.title), findsOneWidget);
    expect(find.byType(NavigationRail), findsOneWidget);
  });

  testWidgets('filter sheet with Marke / Modell', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Filter'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Marke'), findsOneWidget);
    expect(find.text('Wähle zuerst eine Marke'), findsOneWidget);
    expect(find.text('128 Fahrzeuge anzeigen'), findsOneWidget);
  });

  testWidgets('details of an available car', (tester) async {
    await pumpApp(tester, location: Routes.carDetails('1'));
    expect(find.text(golf.title), findsOneWidget);
    expect(find.text('Preisalarm aktivieren'), findsOneWidget);
    expect(find.text('Vergleichen'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Ausstattung & Details'),
      300,
      scrollable: find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
      ),
    );
    expect(find.text('Preisverlauf'), findsOneWidget);
    // Move the tile out from under the sticky bottom bar before tapping.
    await tester.drag(
      find.byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
      ),
      const Offset(0, -400),
    );
    await tester.pump();
    await tester.tap(find.text('Ausstattung & Details'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Inseriert am'), findsOneWidget);
  });

  testWidgets('price alert explanation sheet', (tester) async {
    when(fakes.watchlistStore.hasSeenExplanation)
        .thenAnswer((_) async => false);
    await pumpApp(tester, location: Routes.carDetails('1'));
    await tester.tap(find.text('Preisalarm aktivieren'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(
      find.text(
        'Wir benachrichtigen dich, sobald der Preis sinkt oder das '
        'Fahrzeug verkauft ist.',
      ),
      findsOneWidget,
    );
    expect(find.text('Weiter'), findsOneWidget);
  });

  testWidgets('details of a sold car', (tester) async {
    await pumpApp(tester, location: Routes.carDetails('3'));
    expect(find.byType(Banner), findsOneWidget); // red «Verkauft» ribbon
    final alert = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text('Preisalarm aktivieren'),
        matching: find.byWidgetPredicate((w) => w is FilledButton),
      ),
    );
    expect(alert.onPressed, isNull);
  });

  testWidgets('compare table with 3 cars', (tester) async {
    when(fakes.compareStore.read).thenAnswer((_) async => cars);
    await pumpApp(tester, location: Routes.compare);
    expect(find.text('3 von 4 Fahrzeugen'), findsOneWidget);
    expect(find.text('✓ Bestwert'), findsWidgets);
    await tester.tap(find.text('Nur Unterschiede'));
    await tester.pump();
    expect(find.text('Getriebe'), findsNothing); // all automatic
  });

  testWidgets('compare empty state', (tester) async {
    await pumpApp(tester, location: Routes.compare);
    expect(find.text('Füge mindestens 2 Fahrzeuge hinzu'), findsOneWidget);
  });

  testWidgets('watchlist: banner, change line, sold car', (tester) async {
    when(fakes.watchlistStore.read).thenAnswer(
      (_) async => [
        WatchlistEntry(
          carId: '1',
          priceAtSubscribeEur: 19790,
          subscribedAt: DateTime(2026, 12),
          lastSeenPriceEur: 19790,
        ),
        WatchlistEntry(
          carId: '3',
          priceAtSubscribeEur: 22300,
          subscribedAt: DateTime(2026, 12, 2),
          lastSeenPriceEur: 22300,
          lastSeenSold: true,
        ),
      ],
    );
    when(fakes.permission.isGranted).thenAnswer((_) async => false);
    await pumpApp(tester, location: Routes.watchlist);
    expect(find.text('Benachrichtigungen sind deaktiviert'), findsOneWidget);
    // de_DE puts a non-breaking space before «€».
    expect(find.text('↓ 800\u00a0€ seit Abo'), findsOneWidget);
    expect(find.text('Verkauft'), findsOneWidget);
    expect(find.text('2 Preisalarme'), findsOneWidget);
  });

  testWidgets('watchlist empty state', (tester) async {
    await pumpApp(tester, location: Routes.watchlist);
    expect(find.text('Noch keine Preisalarme'), findsOneWidget);
    expect(find.text('Fahrzeuge entdecken'), findsOneWidget);
  });

  testWidgets('offline banner', (tester) async {
    when(fakes.connectivity.isOnline).thenAnswer((_) async => false);
    await pumpApp(tester);
    expect(find.text('Keine Internetverbindung'), findsOneWidget);
  });
}
