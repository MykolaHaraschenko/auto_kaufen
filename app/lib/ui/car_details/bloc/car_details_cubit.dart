import 'dart:async';

import 'package:app/domain/models/car.dart';
import 'package:app/domain/models/price_change.dart';
import 'package:app/domain/models/price_point.dart';
import 'package:app/domain/repositories/car_repository.dart';
import 'package:app/utils/app_exception.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'car_details_state.dart';

/// Loads one car and its price history in parallel.
class CarDetailsCubit extends Cubit<CarDetailsState> {
  CarDetailsCubit(this._repository, this.carId, {DateTime Function()? now})
    : _now = now ?? DateTime.now,
      super(const CarDetailsLoading());

  final CarRepository _repository;
  final String carId;
  final DateTime Function() _now;

  /// Price history shown in the chart.
  static const chartDays = 90;

  /// Window of «↓ 1.200 € seit 12.11.» under the price.
  static const changeDays = 30;

  /// «Anfrage senden». Returns whether the message was stored.
  Future<bool> sendInquiry(String message) async {
    try {
      await _repository.sendInquiry(carId, message);
      return true;
    } on AppException {
      return false;
    }
  }

  /// First load and «Erneut versuchen».
  Future<void> load() async {
    emit(const CarDetailsLoading());

    // History is nice to have: without it the page still works, the chart
    // is hidden and the change line says «Preis unverändert».
    final historyFuture = _repository
        .priceHistory(carId)
        .then<List<PricePoint>>((h) => h)
        .onError<AppException>((_, _) => const []);

    try {
      final car = await _repository.getById(carId);
      final history = await historyFuture;
      if (isClosed) return;
      final now = _now();
      final cutoff = DateTime(now.year, now.month, now.day - chartDays);
      emit(
        CarDetailsLoaded(
          car: car,
          priceHistory: [
            for (final p in history)
              if (!p.date.isBefore(cutoff)) p,
          ],
          priceChange: PriceChange.fromHistory(history, now: now),
        ),
      );
    } on NotFoundException {
      await historyFuture;
      if (!isClosed) emit(const CarDetailsNotFound());
    } on AppException catch (e) {
      await historyFuture;
      if (!isClosed) emit(CarDetailsFailure(e));
    }
  }
}
