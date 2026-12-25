import 'exchange_rates.dart';

class CurrencyConverter {
  CurrencyConverter._();

  /// Converts foreign currency into ETB.
  ///
  /// Example:
  /// 100 EUR => 17,395.50 ETB
  static Future<double?> toEtb({
    required num amount,
    required String currency,
  }) async {
    final rate = await exchangeRate(currency);

    if (rate == null || rate <= 0) return null;

    final etbAmount = amount * rate;

    return double.parse(etbAmount.toStringAsFixed(2));
  }

  /// Converts ETB into a foreign currency.
  ///
  /// Example:
  /// 17395.50 ETB => 100 EUR
  static Future<double?> fromEtb({
    required num amount,
    required String currency,
  }) async {
    final rate = await exchangeRate(currency);

    if (rate == null || rate <= 0) return null;

    final converted = amount / rate;

    return double.parse(converted.toStringAsFixed(2));
  }

  /// Converts between any two currencies using ETB as the base.
  ///
  /// Example:
  /// USD => EUR
  static Future<double?> convert({
    required num amount,
    required String fromCurrency,
    required String toCurrency,
  }) async {
    final fromRate = await exchangeRate(fromCurrency);
    final toRate = await exchangeRate(toCurrency);

    if (fromRate == null || toRate == null || fromRate <= 0 || toRate <= 0) {
      return null;
    }

    final result = amount * fromRate / toRate;

    return double.parse(result.toStringAsFixed(2));
  }
}
