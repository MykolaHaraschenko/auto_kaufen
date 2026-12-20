abstract final class FilterBounds {
  static const priceMin = 0;
  static const priceMax = 100000;
  static const priceStep = 500;

  static const yearMin = 2005;
  static int get yearMax => DateTime.now().year;

  static const mileageMax = 300000;
  static const mileageStep = 5000;

  /// Value of the quick chip «Bis 15.000 €».
  static const quickPriceMax = 15000;

  /// `null` when the slider sits on the edge, otherwise the rounded value.
  static int? orNull(double value, int edge) {
    final rounded = value.round();
    return rounded == edge ? null : rounded;
  }
}
