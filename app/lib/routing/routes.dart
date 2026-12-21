/// All route paths. No string literals for paths anywhere else.
abstract final class Routes {
  static const search = '/search';
  static const compare = '/compare';
  static const watchlist = '/watchlist';
  static const settings = '/settings';
  static const welcome = '/welcome';
  static const promotionPattern = '/promotion/:id';
  static const carDetailsPattern = '/car/:id';

  static String promotion(String id) => '/promotion/${Uri.encodeComponent(id)}';

  static String carDetails(String id) => '/car/${Uri.encodeComponent(id)}';
}
