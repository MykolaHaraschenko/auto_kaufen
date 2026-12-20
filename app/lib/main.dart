import 'package:app/app.dart';
import 'package:app/config/di.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('de_DE'); // для дат 12.11.2026
  configureDependencies();
  runApp(const App());
}
