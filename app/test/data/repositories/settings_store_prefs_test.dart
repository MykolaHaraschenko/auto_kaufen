import 'package:app/data/repositories/settings_store_prefs.dart';
import 'package:app/domain/models/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late SettingsStorePrefs store;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    store = SettingsStorePrefs(SharedPreferencesAsync());
  });

  test('first read creates a device id and keeps it', () async {
    final first = await store.read();
    expect(first.welcomeSeen, isFalse);
    expect(first.deviceId, matches(RegExp(r'^af-[0-9a-f]{4}$')));
    expect(await store.read(), first);
  });

  test('settings survive a restart', () async {
    const settings = AppSettings(
      welcomeSeen: true,
      pushEnabled: false,
      minSavingEur: 500,
      languageCode: 'en',
      deviceId: 'af-94c2',
    );
    await store.write(settings);
    expect(await store.read(), settings);
  });

  test('broken data → defaults', () async {
    await SharedPreferencesAsync().setString('settings.v1', '{oops');
    expect((await store.read()).pushEnabled, isTrue);
  });
}
