part of 'car_details_cubit.dart';

sealed class CarDetailsState extends Equatable {
  const CarDetailsState();

  @override
  List<Object?> get props => [];
}

/// Skeleton of gallery and text.
final class CarDetailsLoading extends CarDetailsState {
  const CarDetailsLoading();
}

final class CarDetailsLoaded extends CarDetailsState {
  const CarDetailsLoaded({
    required this.car,
    required this.priceHistory,
    required this.priceChange,
  });

  final Car car;

  /// Last [CarDetailsCubit.chartDays] days, oldest first. May be empty.
  final List<PricePoint> priceHistory;

  /// Change of the last [CarDetailsCubit.changeDays] days.
  final PriceChange priceChange;

  @override
  List<Object?> get props => [car, priceHistory, priceChange];
}

/// API answered 404 → «Fahrzeug nicht gefunden».
final class CarDetailsNotFound extends CarDetailsState {
  const CarDetailsNotFound();
}

/// Full-screen error + «Erneut versuchen».
final class CarDetailsFailure extends CarDetailsState {
  const CarDetailsFailure(this.error);
  final AppException error;

  @override
  List<Object?> get props => [error];
}
