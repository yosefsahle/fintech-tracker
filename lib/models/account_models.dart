import 'package:my_money/models/currency_type_model.dart';

class AccountModel {
  final String id;
  final String bankId;
  final String label; // e.g. "Premium Account", "Saving Account", "USD Account"
  final String accountNumber;
  final CurrencyType currencyType;
  final int balanceMinor; // integer minor units (e.g. santim/cents)
  final int? lastSynced; // epoch ms

  const AccountModel({
    required this.id,
    required this.bankId,
    required this.label,
    required this.accountNumber,
    required this.currencyType,
    required this.balanceMinor,
    this.lastSynced,
  });

  AccountModel copyWith({
    String? id,
    String? bankId,
    String? label,
    String? accountNumber,
    CurrencyType? currencyType,
    int? balanceMinor,
    int? lastSynced,
    bool clearLastSynced = false,
  }) {
    return AccountModel(
      id: id ?? this.id,
      bankId: bankId ?? this.bankId,
      label: label ?? this.label,
      accountNumber: accountNumber ?? this.accountNumber,
      currencyType: currencyType ?? this.currencyType,
      balanceMinor: balanceMinor ?? this.balanceMinor,
      lastSynced: clearLastSynced ? null : (lastSynced ?? this.lastSynced),
    );
  }

  Map<String, Object?> toMap() => {
    'id': id,
    'bank_id': bankId,
    'label': label,
    'account_number': accountNumber,
    'currency_type': currencyType.dbValue,
    'balance_minor': balanceMinor,
    'last_synced': lastSynced,
  };

  factory AccountModel.fromMap(Map<String, Object?> map) => AccountModel(
    id: map['id'] as String,
    bankId: map['bank_id'] as String,
    label: map['label'] as String,
    accountNumber: map['account_number'] as String,
    currencyType: CurrencyType.fromDb(map['currency_type'] as String),
    balanceMinor: (map['balance_minor'] as num).toInt(),
    lastSynced: map['last_synced'] as int?,
  );
}
