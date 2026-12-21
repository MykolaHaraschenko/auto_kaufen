import 'package:app/domain/models/car.dart';
import 'package:equatable/equatable.dart';

/// Ring and badge color of a promotion circle.
enum PromotionAccent { red, green, neutral }

/// A campaign: circle above the search results + one story page.
final class Promotion extends Equatable {
  const Promotion({
    required this.id,
    required this.title,
    required this.headline,
    this.subtitle = '',
    this.badge = '',
    this.circleBadge = '',
    this.icon = '',
    this.accent = PromotionAccent.red,
    this.carLabel = '',
    this.benefits = const [],
    this.car,
  });

  final String id;
  final String title; // «Deals des Tages»
  final String subtitle; // «Geprüfte Angebote · Bis 31.12.»
  final String badge; // «Top-Aktion»
  final String headline;
  final String circleBadge; // «Top»
  final String icon; // '' → photo of [car] in the circle
  final PromotionAccent accent;
  final String carLabel; // «−15 % Deal» on the car photo
  final List<PromotionBenefit> benefits;

  /// Featured car. `null` when there is none or it is sold.
  final Car? car;

  @override
  List<Object?> get props => [
    id,
    title,
    subtitle,
    badge,
    headline,
    circleBadge,
    icon,
    accent,
    carLabel,
    benefits,
    car,
  ];
}

/// Short fact under the featured car: «0 % Finanzierung».
final class PromotionBenefit extends Equatable {
  const PromotionBenefit({
    required this.icon,
    required this.text,
    this.highlight = false,
  });

  final String icon;
  final String text;
  final bool highlight;

  @override
  List<Object?> get props => [icon, text, highlight];
}
