enum BankType {
  primary('primary'),
  secondary('secondary'),
  other('other');

  final String dbValue;
  const BankType(this.dbValue);

  static BankType fromDb(String value) {
    return BankType.values.firstWhere(
      (e) => e.dbValue == value,
      orElse: () => BankType.other,
    );
  }
}
