import 'package:app/domain/models/promotion.dart';
import 'package:app/domain/repositories/promotion_repository.dart';
import 'package:app/utils/app_exception.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum PromotionsStatus { loading, success, failure }

final class PromotionsState extends Equatable {
  const PromotionsState({
    this.status = PromotionsStatus.loading,
    this.items = const [],
  });

  final PromotionsStatus status;
  final List<Promotion> items;

  @override
  List<Object?> get props => [status, items];
}

/// Shared by the circles on the search screen and the story pages.
class PromotionsCubit extends Cubit<PromotionsState> {
  PromotionsCubit(this._repository) : super(const PromotionsState());

  final PromotionRepository _repository;

  /// Promotions already on screen stay while loading and on failure.
  Future<void> load() async {
    emit(PromotionsState(items: state.items));
    try {
      final items = await _repository.list();
      if (isClosed) return;
      emit(PromotionsState(status: PromotionsStatus.success, items: items));
    } on AppException {
      if (isClosed) return;
      emit(
        PromotionsState(status: PromotionsStatus.failure, items: state.items),
      );
    }
  }
}
