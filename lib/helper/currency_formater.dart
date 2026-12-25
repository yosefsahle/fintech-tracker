class CurrencyFormatter {
  CurrencyFormatter._();

  static final RegExp _commaRegex = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');

  /// Formats an amount with thousands separators.
  ///
  /// Examples:
  /// 10000       => 10,000.00
  /// 10000.5     => 10,000.50
  /// 10000       => 10,000 (showDecimals: false)
  static String format(
    num amount, {
    bool showDecimals = true,
    String symbol = '',
  }) {
    final isNegative = amount < 0;
    final absAmount = amount.abs();

    final raw = showDecimals
        ? absAmount.toStringAsFixed(2)
        : absAmount.round().toString();

    final parts = raw.split('.');

    final integerPart = parts[0].replaceAllMapped(
      _commaRegex,
      (match) => '${match[1]},',
    );

    final formattedNumber = parts.length > 1
        ? '$integerPart.${parts[1]}'
        : integerPart;

    final signedNumber = isNegative ? '-$formattedNumber' : formattedNumber;

    return symbol.isEmpty ? signedNumber : '$signedNumber $symbol';
  }

  /// Formats values supplied in minor units.
  ///
  /// Example:
  /// 1050 => 10.50
  static String formatMinor(
    int amountMinor, {
    bool showDecimals = true,
    String symbol = '',
  }) {
    return format(
      amountMinor / 100,
      showDecimals: showDecimals,
      symbol: symbol,
    );
  }
}
