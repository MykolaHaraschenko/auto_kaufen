import 'dart:convert';
import 'dart:math';

import 'package:app/domain/models/app_settings.dart';
import 'package:app/domain/repositories/settings_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [SettingsStore] in shared_preferences: one JSON object.
final class SettingsStorePrefs implements SettingsStore {
  SettingsStorePrefs(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const _key = 'settings.v1';

  @override
  Future<AppSettings> read() async {
    final raw = await _prefs.getString(_key);
    if (raw != null) {
      try {
        return fromJson(jsonDecode(raw) as Map<String, dynamic>);
      } on Object {
        // Broken data: start with the defaults below.
      }
    }
    final settings = AppSettings(deviceId: _newDeviceId());
    await write(settings);
    return settings;
  }

  @override
  Future<void> write(AppSettings settings) =>
      _prefs.setString(_key, jsonEncode(toJson(settings)));

  static String _newDeviceId() {
    final value = Random.secure().nextInt(0x10000);
    return 'af-${value.toRadixString(16).padLeft(4, '0')}';
  }

  static Map<String, dynamic> toJson(AppSettings s) => {
    'welcome_seen': s.welcomeSeen,
    'push_enabled': s.pushEnabled,
    'min_saving_eur': s.minSavingEur,
    'language_code': s.languageCode,
    'device_id': s.deviceId,
  };

  static AppSettings fromJson(Map<String, dynamic> j) => AppSettings(
    welcomeSeen: j['welcome_seen'] as bool? ?? false,
    pushEnabled: j['push_enabled'] as bool? ?? true,
    minSavingEur: j['min_saving_eur'] as int? ?? 0,
    languageCode: j['language_code'] as String?,
    deviceId: j['device_id'] as String? ?? _newDeviceId(),
  );
}
