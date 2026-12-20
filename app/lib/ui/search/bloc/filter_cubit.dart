import 'dart:async';

import 'package:app/domain/models/fuel.dart';
import 'package:app/domain/models/search_filter.dart';
import 'package:app/domain/models/transmission.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/utils/app_exception.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'filter_state.dart';

/// Draft filter of the bottom sheet + live «128 Fahrzeuge anzeigen» count.
class FilterCubit extends Cubit<FilterState> {
  FilterCubit(
    this._repository,
    SearchFilter initial, {
    this._debounce = const Duration(milliseconds: 300),
  }) : super(FilterState(draft: initial, isCounting: true)) {
    unawaited(_count());
  }

  final CarRepository _repository;
  final Duration _debounce;
  Timer? _timer;

  /// Grows with every change. A count answer with an older id is stale.
  int _requestId = 0;

  /// Without a make no model can be chosen, so models are cleared too.
  void makesChanged(Set<String> makes) => _update(
        state.draft.copyWith(
          makes: makes,
          models: makes.isEmpty ? const {} : state.draft.models,
        ),
      );

  void modelsChanged(Set<String> models) =>
      _update(state.draft.copyWith(models: models));

  void priceChanged(int? min, int? max) =>
      _update(state.draft.copyWith(priceMinEur: min, priceMaxEur: max));

  void yearChanged(int? min, int? max) =>
      _update(state.draft.copyWith(yearMin: min, yearMax: max));

  void mileageMaxChanged(int? max) =>
      _update(state.draft.copyWith(mileageMaxKm: max));

  void fuelToggled(Fuel fuel) {
    final fuels = {...state.draft.fuels};
    if (!fuels.remove(fuel)) fuels.add(fuel);
    _update(state.draft.copyWith(fuels: fuels));
  }

  void transmissionChanged(Transmission? transmission) =>
      _update(state.draft.copyWith(transmission: transmission));

  /// «Zurücksetzen»: clears the sheet, keeps search text and sort.
  void reset() => _update(
    SearchFilter(query: state.draft.query, sort: state.draft.sort),
  );

  void _update(SearchFilter draft) {
    if (draft == state.draft) return;
    _requestId++; // an answer that is still on its way is now stale
    emit(state.copyWith(draft: draft, isCounting: true));
    _timer?.cancel();
    _timer = Timer(_debounce, () => unawaited(_count()));
  }

  Future<void> _count() async {
    final id = ++_requestId;
    try {
      final count = await _repository.count(state.draft);
      if (id != _requestId || isClosed) return;
      emit(state.copyWith(count: count, isCounting: false, countFailed: false));
    } on AppException {
      if (id != _requestId || isClosed) return;
      emit(state.copyWith(isCounting: false, countFailed: true));
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
