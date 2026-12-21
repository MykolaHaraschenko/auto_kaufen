import 'package:app/routing/routes.dart';

/// Public links to app pages, used for «Teilen».
abstract final class AppLinks {
  /// Override with `--dart-define=SHARE_BASE_URL=https://…`.
  static const _base = String.fromEnvironment(
    'SHARE_BASE_URL',
    defaultValue: 'https://autofinder.app',
  );

  static String promotion(String id) => '$_base${Routes.promotion(id)}';

  static String car(String id) => '$_base${Routes.carDetails(id)}';
}
