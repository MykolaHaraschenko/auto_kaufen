import 'package:app/app.dart';
import 'package:app/domain/models/app_settings.dart';
import 'package:app/domain/models/equipment.dart';
import 'package:app/domain/models/paged.dart';
import 'package:app/domain/models/price_point.dart';
import 'package:app/domain/models/promotion.dart';
import 'package:app/domain/models/watchlist_entry.dart';
import 'package:app/main.dart' show showWelcomeOnFirstStart;
import 'package:app/routing/router.dart';
import 'package:app/routing/routes.dart';
import 'package:app/utils/app_exception.dart';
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
    equipment: const [
      Equipment(
        id: 'tempomat',
        category: EquipmentCategory.comfort,
        group: 'Fahren & Parken',
        name: 'Tempomat',
      ),
      Equipment(
        id: 'keyless',
        category: EquipmentCategory.comfort,
        group: 'Türen & Zugang',
        name: 'Schlüssellose Zentralverriegelung',
      ),
      Equipment(
        id: 'radio-dab',
        category: EquipmentCategory.multimedia,
        group: 'Audio & Bedienung',
        name: 'Radio DAB',
      ),
      Equipment(
        id: '5-sitzer',
        category: EquipmentCategory.other,
        name: '5-Sitzer',
      ),
    ],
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
    AppSettings settings = const AppSettings(welcomeSeen: true),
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
    showWelcomeOnFirstStart(settings);
    await tester.pumpWidget(App(initialSettings: settings));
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
    expect(find.text('Telefonieren'), findsOneWidget);
    expect(find.text('Auto anfragen'), findsOneWidget);

    Future<void> showText(String text) => tester.scrollUntilVisible(
          find.text(text),
          200,
          scrollable: find.byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          ),
        );
    // The first category is open, the others open together.
    await showText('Tempomat');
    expect(find.text('Fahren & Parken'), findsOneWidget);
    expect(find.text('Radio DAB'), findsNothing);
    await tester.ensureVisible(find.text('Alle öffnen'));
    await tester.pump();
    await tester.tap(find.text('Alle öffnen'));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Alle schließen'), findsOneWidget);
    await showText('Radio DAB');
    await showText('Preisverlauf');
    await showText('München');
    expect(find.text('ca. 12 km entfernt · Händler'), findsOneWidget);
  });

  testWidgets('call and inquiry', (tester) async {
    when(
      () => fakes.repo.sendInquiry(any(), any()),
    ).thenAnswer((_) async => throw const NetworkException());
    await pumpApp(tester, location: Routes.carDetails('1'));
    await tester.tap(find.text('Telefonieren'));
    verify(() => fakes.calls.call('+498999998123')).called(1);

    await tester.tap(find.text('Auto anfragen'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.enterText(find.byType(TextField).last, 'Noch da?');
    await tester.pump();
    await tester.tap(find.text('Anfrage senden'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    // Failed: the sheet stays open with the text.
    expect(find.text('Noch da?'), findsOneWidget);
    expect(find.textContaining('nicht geklappt'), findsOneWidget);

    when(
      () => fakes.repo.sendInquiry(any(), any()),
    ).thenAnswer((_) async {});
    await tester.tap(find.text('Anfrage senden'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Anfrage an Anbieter gesendet'), findsOneWidget);
    verify(() => fakes.repo.sendInquiry('1', 'Noch da?')).called(2);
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
    for (final label in [
      'Preisalarm aktivieren',
      'Telefonieren',
      'Auto anfragen',
    ]) {
      final button = tester.widget<ButtonStyleButton>(
        find.ancestor(
          of: find.text(label),
          matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
        ),
      );
      expect(button.onPressed, isNull, reason: label);
    }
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

  testWidgets('start screen only until it was closed', (tester) async {
    await pumpApp(tester, settings: const AppSettings());
    final list = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Gezielt suchen'),
      200,
      scrollable: list,
    );
    await tester.drag(list, const Offset(0, 3000));
    await tester.pump();
    await tester.tap(find.text('Überspringen'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(golf.title), findsOneWidget);
    final saved =
        verify(() => fakes.settingsStore.write(captureAny())).captured.single;
    expect((saved as AppSettings).welcomeSeen, isTrue);
  });

  testWidgets('a shared link skips the start screen', (tester) async {
    router.go(Routes.carDetails('1'));
    showWelcomeOnFirstStart(const AppSettings());
    expect(
      router.routeInformationProvider.value.uri.path,
      Routes.carDetails('1'),
    );
  });

  group('promotions', () {
    setUp(() {
      when(fakes.promotions.list).thenAnswer(
        (_) async => [
          Promotion(
            id: 'deals',
            title: 'Deals des Tages',
            subtitle: 'Geprüfte Angebote · Bis 31.12.',
            badge: 'Top-Aktion',
            headline: 'Starke Vorteile auf geprüfte Gebrauchtwagen',
            circleBadge: 'Top',
            icon: 'percent',
            carLabel: '−15 % Deal',
            car: golf,
            benefits: const [
              PromotionBenefit(icon: 'sell', text: 'Bis −1.500 € Rabatt'),
              PromotionBenefit(icon: 'ac_unit', text: 'Inkl. Winter-Paket'),
              PromotionBenefit(
                icon: 'verified',
                text: 'Sofort verfügbar',
                highlight: true,
              ),
            ],
          ),
          const Promotion(
            id: 'winter',
            title: 'Winter-Paket',
            headline: 'Startklar für die kalte Jahreszeit',
          ),
        ],
      );
    });

    Future<void> settle(WidgetTester tester) async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 600));
    }

    testWidgets('circle opens the story; swipe, tap, close', (tester) async {
      await pumpApp(tester);
      await tester.tap(find.text('Deals des Tages'));
      await settle(tester);
      expect(
        find.text('Starke Vorteile auf geprüfte Gebrauchtwagen'),
        findsOneWidget,
      );
      expect(find.text('AutoFinder · Deals des Tages'), findsOneWidget);

      await tester.fling(find.byType(PageView), const Offset(-300, 0), 1000);
      await settle(tester);
      expect(find.text('AutoFinder · Winter-Paket'), findsOneWidget);

      final page = tester.getRect(find.byType(PageView));
      await tester.tapAt(page.bottomLeft + const Offset(20, -20)); // back
      await settle(tester);
      expect(find.text('AutoFinder · Deals des Tages'), findsOneWidget);

      await tester.tap(find.byTooltip('Schließen'));
      await settle(tester);
      expect(find.byType(PageView), findsNothing);
    });

    testWidgets('tap after the last page closes the story', (tester) async {
      await pumpApp(tester);
      await tester.tap(find.text('Winter-Paket'));
      await settle(tester);
      final page = tester.getRect(find.byType(PageView));
      await tester.tapAt(page.bottomRight - const Offset(20, 20));
      await settle(tester);
      expect(find.byType(PageView), findsNothing);
    });
  });

  testWidgets('settings: switch, minimum saving, clear, language',
      (tester) async {
    when(fakes.compareStore.read).thenAnswer((_) async => cars);
    await pumpApp(tester, location: Routes.settings);
    Future<void> tap(String text) async {
      await tester.tap(find.text(text).last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
    }

    expect(find.text('Design'), findsNothing); // one palette
    expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);
    await tap('Preisalarme (Push)');
    expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);

    await tap('Mindest-Ersparnis');
    await tap('Ab 500\u00a0€ melden');
    expect(find.text('Ab 500\u00a0€ melden'), findsOneWidget);

    expect(find.text('3 Fahrzeuge lokal gespeichert'), findsOneWidget);
    await tap('Vergleichsliste leeren');
    expect(find.text('Keine Fahrzeuge gespeichert'), findsOneWidget);
    await tap('Rückgängig');
    expect(find.text('3 Fahrzeuge lokal gespeichert'), findsOneWidget);

    await tap('Sprache & Region');
    await tap('English');
    expect(find.text('Minimum saving'), findsOneWidget);
  });

  testWidgets('dark system setting does not change the palette',
      (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    await pumpApp(tester);
    final theme = Theme.of(tester.element(find.text(golf.title)));
    expect(theme.brightness, Brightness.light);
    expect(theme.colorScheme.primary, const Color(0xFFD90A1E));
  });
}
