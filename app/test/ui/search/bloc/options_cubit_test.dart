import 'package:app/ui/search/bloc/options_cubit.dart';
import 'package:app/utils/app_exception.dart';
import 'package:bloc_test/bloc_test.dart';

void main() {
  blocTest<OptionsCubit, OptionsState>(
    'loads the options',
    build: () => OptionsCubit(() async => ['Audi', 'BMW']),
    act: (c) => c.load(),
    expect: () => [
      const OptionsState(),
      const OptionsState(
        status: OptionsStatus.success,
        options: ['Audi', 'BMW'],
      ),
    ],
  );

  blocTest<OptionsCubit, OptionsState>(
    'API error → failure (retry button)',
    build: () => OptionsCubit(() async => throw const NetworkException()),
    act: (c) => c.load(),
    expect: () => [
      const OptionsState(),
      const OptionsState(status: OptionsStatus.failure),
    ],
  );
}
