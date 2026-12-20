import 'dart:async';

import 'package:app/domain/services/connectivity_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// `true` while online. Drives the «Keine Internetverbindung» banner.
class ConnectivityCubit extends Cubit<bool> {
  ConnectivityCubit(this._service) : super(true);

  final ConnectivityService _service;
  StreamSubscription<bool>? _subscription;

  /// Starts listening. Errors of the platform plugin count as online,
  /// so a plugin problem never hides the app behind a wrong banner.
  Future<void> start() async {
    _subscription = _service.onlineChanges.listen(
      (online) => isClosed ? null : emit(online),
      onError: (Object _) {},
    );
    try {
      final online = await _service.isOnline();
      if (!isClosed) emit(online);
    } on Object {
      // keep «online»
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return await super.close();
  }
}
