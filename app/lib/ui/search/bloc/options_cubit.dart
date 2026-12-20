import 'package:app/utils/app_exception.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Loads the choices of a multi-select sheet (makes or models).
class OptionsCubit extends Cubit<OptionsState> {
  OptionsCubit(this._load) : super(const OptionsState());

  final Future<List<String>> Function() _load;

  Future<void> load() async {
    emit(const OptionsState());
    try {
      final options = await _load();
      if (!isClosed) {
        emit(OptionsState(status: OptionsStatus.success, options: options));
      }
    } on AppException {
      if (!isClosed) emit(const OptionsState(status: OptionsStatus.failure));
    }
  }
}

enum OptionsStatus { loading, success, failure }

final class OptionsState extends Equatable {
  const OptionsState({
    this.status = OptionsStatus.loading,
    this.options = const [],
  });

  final OptionsStatus status;
  final List<String> options;

  @override
  List<Object?> get props => [status, options];
}
