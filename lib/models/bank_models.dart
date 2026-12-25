import 'package:my_money/models/account_models.dart';
import 'package:my_money/models/ban_type_model.dart';

class BankModel {
  final String id;
  final String name;
  final BankType bankType;
  final int? lastSynced; // epoch ms
  final int createdAt; // epoch ms

  const BankModel({
    required this.id,
    required this.name,
    required this.bankType,
    this.lastSynced,
    required this.createdAt,
  });

  BankModel copyWith({
    String? id,
    String? name,
    BankType? bankType,
    int? lastSynced,
    bool clearLastSynced = false,
    int? createdAt,
  }) {
    return BankModel(
      id: id ?? this.id,
      name: name ?? this.name,
      bankType: bankType ?? this.bankType,
      lastSynced: clearLastSynced ? null : (lastSynced ?? this.lastSynced),
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, Object?> toMap() => {
    'id': id,
    'name': name,
    'bank_type': bankType.dbValue,
    'last_synced': lastSynced,
    'created_at': createdAt,
  };

  factory BankModel.fromMap(Map<String, Object?> map) => BankModel(
    id: map['id'] as String,
    name: map['name'] as String,
    bankType: BankType.fromDb(map['bank_type'] as String),
    lastSynced: map['last_synced'] as int?,
    createdAt: map['created_at'] as int,
  );
}

/// View model for Banks list screens (bank + its accounts).
class BankWithAccounts {
  final BankModel bank;
  final List<AccountModel> accounts;

  const BankWithAccounts({required this.bank, required this.accounts});

  int get accountCount => accounts.length;
}
