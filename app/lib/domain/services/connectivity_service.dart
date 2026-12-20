/// Whether the device has a network connection.
abstract interface class ConnectivityService {
  Future<bool> isOnline();

  /// Emits on every change.
  Stream<bool> get onlineChanges;
}
