enum CurrencyType {
  birr('birr'),
  usd('usd'),
  euro('euro'),
  other('Other');

  final String dbValue;
  const CurrencyType(this.dbValue);

  static CurrencyType fromDb(String value) {
    return CurrencyType.values.firstWhere(
      (e) => e.dbValue == value,
      orElse: () => CurrencyType.other,
    );
  }
}
