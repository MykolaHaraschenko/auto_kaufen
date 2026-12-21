import 'dart:async';

import 'package:app/domain/models/app_settings.dart';
import 'package:app/domain/repositories/settings_store.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// App-wide settings. They are read before the first frame (`main`), so
/// the start screen and the language never flicker.
class SettingsCubit extends Cubit<AppSettings> {
  SettingsCubit(this._store, AppSettings initial) : super(initial);

  final SettingsStore _store;

  void welcomeClosed() => _update(state.copyWith(welcomeSeen: true));

  void pushChanged({required bool enabled}) =>
      _update(state.copyWith(pushEnabled: enabled));

  void minSavingChanged(int eur) => _update(state.copyWith(minSavingEur: eur));

  void languageChanged(String code) =>
      _update(state.copyWith(languageCode: code));

  void _update(AppSettings next) {
    if (next == state) return;
    emit(next);
    unawaited(_persist(next));
  }

  /// Best effort: the setting works until the restart even if this fails.
  Future<void> _persist(AppSettings settings) async {
    try {
      await _store.write(settings);
    } on Object {
      // ignore
    }
  }
}
