import 'dart:async';

import 'package:app/ui/core/bloc/connectivity_cubit.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../../helpers/app_harness.dart';

void main() {
  late MockConnectivity service;
  late StreamController<bool> changes;

  setUp(() {
    service = MockConnectivity();
    changes = StreamController<bool>();
    when(() => service.onlineChanges).thenAnswer((_) => changes.stream);
  });

  tearDown(() => changes.close());

  blocTest<ConnectivityCubit, bool>(
    'follows the current state and every change',
    build: () {
      when(service.isOnline).thenAnswer((_) async => false);
      return ConnectivityCubit(service);
    },
    act: (c) async {
      await c.start();
      changes.add(true);
    },
    expect: () => [false, true],
  );

  blocTest<ConnectivityCubit, bool>(
    'plugin error counts as online',
    build: () {
      when(service.isOnline).thenThrow(Exception('no plugin'));
      return ConnectivityCubit(service);
    },
    act: (c) => c.start(),
    expect: () => <bool>[],
  );
}
