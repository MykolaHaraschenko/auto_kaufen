import 'package:app/data/mappers/car_mapper.dart';
import 'package:app/data/models/promotion_dto.dart';
import 'package:app/data/services/api_client.dart';
import 'package:app/domain/models/promotion.dart';
import 'package:app/domain/repositories/promotion_repository.dart';
import 'package:app/utils/app_exception.dart';

/// [PromotionRepository] backed by the Go API.
final class PromotionRepositoryApi implements PromotionRepository {
  PromotionRepositoryApi(this._api);

  final ApiClient _api;

  @override
  Future<List<Promotion>> list() async {
    try {
      final json = await _api.get<List<dynamic>>('/api/v1/promotions');
      return [
        for (final e in json)
          _toDomain(PromotionDto.fromJson(e as Map<String, dynamic>)),
      ];
    } on AppException {
      rethrow;
    } on Object catch (e) {
      throw ParsingException(e.toString());
    }
  }

  static Promotion _toDomain(PromotionDto d) => Promotion(
    id: d.id,
    title: d.title,
    subtitle: d.subtitle,
    badge: d.badge,
    headline: d.headline,
    circleBadge: d.circleBadge,
    icon: d.icon,
    accent: switch (d.accent) {
      'green' => PromotionAccent.green,
      'neutral' => PromotionAccent.neutral,
      _ => PromotionAccent.red,
    },
    carLabel: d.carLabel,
    benefits: [
      for (final b in d.benefits)
        PromotionBenefit(icon: b.icon, text: b.text, highlight: b.highlight),
    ],
    car: d.car?.toDomain(),
  );
}
