import 'package:intl/intl.dart';

/// German number and date formats: 18.990 €, 85.000 km, 12.11.2026.
///
/// Dates need `initializeDateFormatting('de_DE')` (done in `main()`).
abstract final class Formatters {
  static final _price = NumberFormat.currency(
    locale: 'de_DE',
    symbol: '€',
    decimalDigits: 0,
  );
  static final _number = NumberFormat.decimalPattern('de_DE');
  static final _consumption = NumberFormat('0.0', 'de_DE');

  static String price(int eur) => _price.format(eur);
  static String mileage(int km) => '${_number.format(km)} km';
  static String number(int value) => _number.format(value);

  /// «5,4 l/100 km»
  static String consumption(double l100km) =>
      '${_consumption.format(l100km)} l/100 km';

  /// «130 PS»
  static String power(int ps) => '${_number.format(ps)} PS';

  /// «130 PS (96 kW)»
  static String powerWithKw(int ps) =>
      '${power(ps)} (${_number.format(kw(ps))} kW)';

  /// 1 PS = 0,73549875 kW.
  static int kw(int ps) => (ps * 0.73549875).round();

  /// «12.11.»
  static String dayMonth(DateTime date) =>
      DateFormat('dd.MM.', 'de_DE').format(date);

  /// «12.11.2026»
  static String date(DateTime date) =>
      DateFormat('dd.MM.yyyy', 'de_DE').format(date);
}
