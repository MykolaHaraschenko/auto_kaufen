import 'package:app/domain/models/app_settings.dart';

/// Local storage of the app settings.
abstract interface class SettingsStore {
  /// Defaults on the first start.
  Future<AppSettings> read();

  Future<void> write(AppSettings settings);
}
