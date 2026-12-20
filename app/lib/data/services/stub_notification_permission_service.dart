import 'package:app/domain/services/notification_permission_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stand-in until FCM is integrated: «granting» just flips a saved flag.
/// Replace with a real implementation (e.g. firebase_messaging +
/// permission_handler) without touching the UI.
final class StubNotificationPermissionService
    implements NotificationPermissionService {
  StubNotificationPermissionService(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const _key = 'notifications.granted';

  @override
  Future<bool> isGranted() async => await _prefs.getBool(_key) ?? false;

  @override
  Future<bool> request() async {
    await _prefs.setBool(_key, true);
    return true;
  }

  /// There are no real settings to open; pretend the user enabled them.
  @override
  Future<void> openSettings() => _prefs.setBool(_key, true);
}
