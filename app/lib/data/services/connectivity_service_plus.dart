import 'package:app/domain/services/connectivity_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// [ConnectivityService] backed by connectivity_plus.
///
/// Note: a network interface does not guarantee internet access; API
/// errors are still handled by each screen.
final class ConnectivityServicePlus implements ConnectivityService {
  ConnectivityServicePlus([Connectivity? connectivity])
      : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  static bool _online(List<ConnectivityResult> r) =>
      r.any((e) => e != ConnectivityResult.none);

  @override
  Future<bool> isOnline() async =>
      _online(await _connectivity.checkConnectivity());

  @override
  Stream<bool> get onlineChanges =>
      _connectivity.onConnectivityChanged.map(_online).distinct();
}
