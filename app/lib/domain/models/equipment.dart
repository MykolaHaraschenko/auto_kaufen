import 'package:equatable/equatable.dart';

/// Sections of «Ausstattung & Details», in display order.
enum EquipmentCategory {
  comfort,
  multimedia,
  safety,
  transmission,
  environment,
  extras,
  other,
}

/// One thing a car is equipped with, e.g. «Sitzheizung vorn».
final class Equipment extends Equatable {
  const Equipment({
    required this.id,
    required this.category,
    required this.name,
    this.group = '',
  });

  final String id;
  final EquipmentCategory category;

  /// Sub-heading inside the category («Sitze & Innenraum»). May be empty.
  final String group;

  /// German trade term from the catalog; not translated.
  final String name;

  @override
  List<Object?> get props => [id, category, group, name];
}
