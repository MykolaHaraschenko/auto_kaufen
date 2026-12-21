import 'package:app/domain/models/promotion.dart';

/// Source of the current campaigns.
abstract interface class PromotionRepository {
  /// Active promotions in display order. Throws `AppException`.
  Future<List<Promotion>> list();
}
