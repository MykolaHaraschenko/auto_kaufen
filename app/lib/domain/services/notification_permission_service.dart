/// Permission for push notifications. Real push (FCM) is not built yet:
/// the app uses a stub until then.
abstract interface class NotificationPermissionService {
  Future<bool> isGranted();

  /// Shows the system prompt. Returns whether permission is granted now.
  Future<bool> request();

  /// Opens the system notification settings of the app.
  Future<void> openSettings();
}
