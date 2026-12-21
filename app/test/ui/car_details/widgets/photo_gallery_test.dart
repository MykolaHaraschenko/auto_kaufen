import 'package:app/l10n/l10n.dart';
import 'package:app/ui/car_details/widgets/photo_gallery.dart';
import 'package:app/ui/car_details/widgets/photo_viewer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> openSecondPhoto(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('de'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            height: 300,
            child: PhotoGallery(
              imageUrls: const ['http://x/1', 'http://x/2', 'http://x/3'],
              isSold: false,
              onShare: () {},
            ),
          ),
        ),
      ),
    );
    await settle(tester);
    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1500);
    await settle(tester);
    await tester.tapAt(tester.getCenter(find.byType(PageView)));
    await settle(tester);
  }

  Finder inViewer(Finder finder) =>
      find.descendant(of: find.byType(PhotoViewer), matching: finder);

  double scale(WidgetTester tester) => tester
      .widget<InteractiveViewer>(find.byType(InteractiveViewer).first)
      .transformationController!
      .value
      .getMaxScaleOnAxis();

  testWidgets('tap opens the same photo; swipe is kept after closing', (
    tester,
  ) async {
    await openSecondPhoto(tester);
    expect(inViewer(find.text('2 / 3')), findsOneWidget);

    await tester.fling(
      inViewer(find.byType(PageView)),
      const Offset(-400, 0),
      1500,
    );
    await settle(tester);
    expect(inViewer(find.text('3 / 3')), findsOneWidget);

    await tester.tap(find.byTooltip('Schließen'));
    await settle(tester);
    expect(find.byType(PhotoViewer), findsNothing);
    expect(find.text('3 / 3'), findsOneWidget);
  });

  testWidgets('double tap zooms; a zoomed photo does not turn the page', (
    tester,
  ) async {
    await openSecondPhoto(tester);
    final center = tester.getCenter(find.byType(PhotoViewer));
    Future<void> doubleTap() async {
      await tester.tapAt(center);
      await tester.pump(const Duration(milliseconds: 80));
      await tester.tapAt(center);
      await settle(tester);
    }

    await doubleTap();
    expect(scale(tester), 2.5);
    await tester.flingFrom(center, const Offset(-300, 0), 1500);
    await settle(tester);
    expect(inViewer(find.text('2 / 3')), findsOneWidget);

    await doubleTap();
    expect(scale(tester), 1);
  });

  testWidgets('pinch zooms instead of turning the page', (tester) async {
    await openSecondPhoto(tester);
    final center = tester.getCenter(find.byType(PhotoViewer));
    final left = await tester.startGesture(center - const Offset(30, 0));
    final right = await tester.startGesture(center + const Offset(30, 0));
    await tester.pump();
    for (var i = 0; i < 10; i++) {
      await left.moveBy(const Offset(-10, 0));
      await right.moveBy(const Offset(10, 0));
      await tester.pump();
    }
    await left.up();
    await right.up();
    await settle(tester);
    expect(scale(tester), greaterThan(1.5));
    expect(inViewer(find.text('2 / 3')), findsOneWidget);
  });
}
