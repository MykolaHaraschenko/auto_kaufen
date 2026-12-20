import 'package:app/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/app_harness.dart';

void main() {
  late AppFakes fakes;

  setUpAll(registerFallbacks);
  setUp(() => fakes = registerFakes());
  tearDown(resetFakes);

  testWidgets('app starts on search tab', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('de')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();
    expect(find.text('Keine Fahrzeuge gefunden'), findsOneWidget);
    expect(fakes.repo, isNotNull);
  });
}
