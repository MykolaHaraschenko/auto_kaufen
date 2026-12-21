import 'package:equatable/equatable.dart';

/// What the user chose on the settings screen, plus first-start data.
final class AppSettings extends Equatable {
  const AppSettings({
    this.welcomeSeen = false,
    this.pushEnabled = true,
    this.minSavingEur = 0,
    this.languageCode,
    this.deviceId = '',
  });

  /// `false` until the start screen was closed once.
  final bool welcomeSeen;

  /// «Preisalarme (Push)». Works together with the system permission.
  final bool pushEnabled;

  /// «Mindest-Ersparnis»: smaller price drops are not reported.
  /// `0` = report every change.
  final int minSavingEur;

  /// `de` or `en`; `null` follows the device.
  final String? languageCode;

  /// Random id of this installation («af-94c2»), for support only.
  final String deviceId;

  static const minSavingOptions = [0, 100, 250, 500, 1000];

  AppSettings copyWith({
    bool? welcomeSeen,
    bool? pushEnabled,
    int? minSavingEur,
    String? languageCode,
    String? deviceId,
  }) => AppSettings(
    welcomeSeen: welcomeSeen ?? this.welcomeSeen,
    pushEnabled: pushEnabled ?? this.pushEnabled,
    minSavingEur: minSavingEur ?? this.minSavingEur,
    languageCode: languageCode ?? this.languageCode,
    deviceId: deviceId ?? this.deviceId,
  );

  @override
  List<Object?> get props => [
    welcomeSeen,
    pushEnabled,
    minSavingEur,
    languageCode,
    deviceId,
  ];
}
