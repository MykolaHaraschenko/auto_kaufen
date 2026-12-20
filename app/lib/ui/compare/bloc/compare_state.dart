part of 'compare_cubit.dart';

enum CompareStatus { loading, ready, failure }

final class CompareState extends Equatable {
  const CompareState({
    this.status = CompareStatus.loading,
    this.cars = const [],
    this.onlyDifferences = false,
  });

  final CompareStatus status;

  /// In the order they were added.
  final List<Car> cars;

  /// «Nur Unterschiede»: hide rows where all values are equal.
  final bool onlyDifferences;

  int get count => cars.length;
  bool contains(String id) => cars.any((c) => c.id == id);

  CompareState copyWith({
    CompareStatus? status,
    List<Car>? cars,
    bool? onlyDifferences,
  }) =>
      CompareState(
        status: status ?? this.status,
        cars: cars ?? this.cars,
        onlyDifferences: onlyDifferences ?? this.onlyDifferences,
      );

  @override
  List<Object?> get props => [status, cars, onlyDifferences];
}
