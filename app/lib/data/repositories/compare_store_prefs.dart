import 'dart:convert';

import 'package:app/data/mappers/car_mapper.dart';
import 'package:app/data/models/car_dto.dart';
import 'package:app/domain/models/car.dart';
import 'package:app/domain/repositories/compare_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [CompareStore] in shared_preferences: one JSON list of car DTOs.
final class CompareStorePrefs implements CompareStore {
  CompareStorePrefs(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const _key = 'compare.cars.v1';

  @override
  Future<List<Car>> read() async {
    final raw = await _prefs.getString(_key);
    if (raw == null) return const [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return [
        for (final e in list)
          CarDto.fromJson(e as Map<String, dynamic>).toDomain(),
      ];
    } on Object {
      // Broken or outdated data: start with an empty list.
      await _prefs.remove(_key);
      return const [];
    }
  }

  @override
  Future<void> write(List<Car> cars) => _prefs.setString(
        _key,
        jsonEncode([for (final c in cars) c.toDto().toJson()]),
      );
}
