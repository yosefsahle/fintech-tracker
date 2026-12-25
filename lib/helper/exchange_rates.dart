import 'dart:convert';
import 'dart:io';

/// Fetches the official NBE indicative exchange rate.
///
/// Returns ETB per one unit of foreign currency.
///
/// Example:
/// exchangeRate('EUR') => 173.955
class ExchangeRates {
  ExchangeRates._();

  static final HttpClient _client = HttpClient()
    ..connectionTimeout = const Duration(seconds: 10);

  // Cache exchange rates to avoid repeated API requests.
  static final Map<String, _CachedRate> _cache = {};

  static const Duration cacheDuration = Duration(hours: 24);

  /// Normalize currency names and aliases into ISO currency codes.
  static String normalizeCurrency(String currency) {
    final normalized = currency.trim().toLowerCase();

    return switch (normalized) {
      'usd' || 'dollar' || 'us dollar' => 'USD',
      'eur' || 'euro' => 'EUR',
      'gbp' || 'pound' || 'pound sterling' => 'GBP',
      'kes' || 'kenyan shilling' => 'KES',
      'aed' || 'uae dirham' => 'AED',
      'sar' || 'saudi riyal' => 'SAR',
      'inr' || 'indian rupee' => 'INR',
      'cny' || 'chinese yuan' => 'CNY',
      'jpy' || 'japanese yen' => 'JPY',
      'aud' || 'australian dollar' => 'AUD',
      'cad' || 'canadian dollar' => 'CAD',
      'chf' || 'swiss franc' => 'CHF',
      'zar' || 'south african rand' => 'ZAR',
      'kwd' || 'kuwaiti dinar' => 'KWD',
      'djf' || 'djibouti franc' => 'DJF',
      'dkk' || 'danish krone' => 'DKK',
      'nok' || 'norwegian krone' => 'NOK',
      'sek' || 'swedish krona' => 'SEK',
      'xdr' || 'sdr' => 'XDR',
      'etb' || 'birr' || 'ethiopian birr' => 'ETB',
      _ => normalized.toUpperCase(),
    };
  }

  /// Get the exchange rate for a currency.
  static Future<double?> getRate(String currency) async {
    final code = normalizeCurrency(currency);

    if (code == 'ETB') return 1.0;

    // Check cache first.
    final cached = _cache[code];

    if (cached != null &&
        DateTime.now().difference(cached.timestamp) < cacheDuration) {
      return cached.rate;
    }

    try {
      final today = DateTime.now();

      // Check today and up to 7 previous days.
      for (int i = 0; i <= 7; i++) {
        final date = today.subtract(Duration(days: i));

        final dateString =
            '${date.year.toString().padLeft(4, '0')}-'
            '${date.month.toString().padLeft(2, '0')}-'
            '${date.day.toString().padLeft(2, '0')}';

        final uri = Uri.https('api.nbe.gov.et', '/api/filter-exchange-rates', {
          'date': dateString,
        });

        final response = await _getJson(uri);

        if (response == null) continue;

        final rate = _extractNbeRate(response, code);

        if (rate != null && rate > 0) {
          final roundedRate = double.parse(rate.toStringAsFixed(4));

          _cache[code] = _CachedRate(
            rate: roundedRate,
            timestamp: DateTime.now(),
          );

          print('NBE $code rate: $roundedRate ($dateString)');

          return roundedRate;
        }
      }

      // If the API is unavailable, return an expired cached rate
      // rather than losing the ability to display conversions.
      if (cached != null) {
        print('Using expired cached NBE rate for $code');
        return cached.rate;
      }

      return null;
    } catch (e) {
      print('NBE Exchange Rate Error: $e');

      // Fallback to previously cached rate.
      return cached?.rate;
    }
  }

  /// Extract the requested currency rate from the NBE response.
  static double? _extractNbeRate(dynamic response, String code) {
    if (response is! Map) return null;

    final data = response['data'];

    if (data is! List) return null;

    for (final item in data) {
      if (item is! Map) continue;

      final currency = item['currency'];

      String? currencyCode;

      if (currency is Map) {
        currencyCode = currency['code']?.toString();
      } else if (currency is String) {
        currencyCode = currency;
      }

      currencyCode ??= item['currency_code']?.toString();
      currencyCode ??= item['currencyCode']?.toString();
      currencyCode ??= item['code']?.toString();

      if (currencyCode?.trim().toUpperCase() != code) {
        continue;
      }

      // Prefer weighted average.
      final weightedAverage =
          item['weighted_average'] ??
          item['weightedAverage'] ??
          item['weighted_avg'] ??
          item['average'];

      final rate = _parseRate(weightedAverage);

      if (rate != null && rate > 0) {
        return rate;
      }

      // Fallback to buying and selling average.
      final buying = _parseRate(item['buying'] ?? item['buying_rate']);

      final selling = _parseRate(item['selling'] ?? item['selling_rate']);

      if (buying != null && selling != null) {
        final average = (buying + selling) / 2;

        if (average > 0) return average;
      }
    }

    return null;
  }

  /// Safely parse numeric values.
  static double? _parseRate(dynamic value) {
    if (value is num) return value.toDouble();

    if (value is String) {
      return double.tryParse(value.trim());
    }

    return null;
  }

  /// HTTP JSON helper.
  static Future<dynamic> _getJson(Uri uri) async {
    try {
      final request = await _client
          .getUrl(uri)
          .timeout(const Duration(seconds: 15));

      request.headers.set(HttpHeaders.acceptHeader, 'application/json');

      final response = await request.close().timeout(
        const Duration(seconds: 15),
      );

      if (response.statusCode != 200) {
        print('NBE HTTP Error: ${response.statusCode}');
        return null;
      }

      final body = await response
          .transform(utf8.decoder)
          .join()
          .timeout(const Duration(seconds: 15));

      return jsonDecode(body);
    } catch (e) {
      print('NBE Request Error: $e');
      return null;
    }
  }

  /// Clear cached rates manually if needed.
  static void clearCache() {
    _cache.clear();
  }
}

/// Cached exchange rate.
class _CachedRate {
  final double rate;
  final DateTime timestamp;

  _CachedRate({required this.rate, required this.timestamp});
}

/// Backward-compatible helper.
/// Existing calls to exchangeRate('EUR') will continue working.
Future<double?> exchangeRate(String currency) {
  return ExchangeRates.getRate(currency);
}
