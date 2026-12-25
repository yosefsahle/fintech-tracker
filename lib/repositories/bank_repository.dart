import 'package:my_money/database/app_database.dart';
import 'package:my_money/models/account_models.dart';
import 'package:my_money/models/bank_models.dart';
import 'package:sqflite/sqflite.dart';

class BankRepository {
  final AppDatabase _dbProvider;

  BankRepository({AppDatabase? dbProvider})
    : _dbProvider = dbProvider ?? AppDatabase.instance;

  Future<void> createBank(BankModel bank) async {
    final db = await _dbProvider.database;
    await db.insert(
      'banks',
      bank.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  /// Creates a bank and optional initial accounts atomically (e.g., right after onboarding).
  Future<void> createBankWithAccounts({
    required BankModel bank,
    List<AccountModel> initialAccounts = const [],
  }) async {
    final db = await _dbProvider.database;
    await db.transaction((txn) async {
      await txn.insert('banks', bank.toMap());
      for (final account in initialAccounts) {
        await txn.insert('accounts', account.toMap());
      }
    });
  }

  Future<void> updateBank(BankModel bank) async {
    final db = await _dbProvider.database;
    await db.update(
      'banks',
      bank.toMap(),
      where: 'id = ?',
      whereArgs: [bank.id],
    );
  }

  Future<BankModel?> getBankById(String id) async {
    final db = await _dbProvider.database;
    final rows = await db.query(
      'banks',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return BankModel.fromMap(rows.first);
  }

  Future<List<BankModel>> getAllBanks() async {
    print("Its Reaching here right?");
    final db = await _dbProvider.database;
    print(db.path);

    final rows = await db.query('banks', orderBy: 'created_at DESC');
    return rows.map(BankModel.fromMap).toList();
  }

  Future<List<BankWithAccounts>> getAllBanksWithAccounts() async {
    print("Its Reaching here right?");
    final db = await _dbProvider.database;
    print(db.path);
    final bankRows = await db.query('banks', orderBy: 'created_at DESC');
    final accountRows = await db.query('accounts', orderBy: 'label ASC');

    final accountsByBank = <String, List<AccountModel>>{};
    print("This are the total banks");
    print(bankRows.length);
    for (final row in accountRows) {
      final acc = AccountModel.fromMap(row);
      accountsByBank.putIfAbsent(acc.bankId, () => []).add(acc);
    }

    return bankRows.map((row) {
      final bank = BankModel.fromMap(row);
      print("This are the banks to print");
      print(bank);
      return BankWithAccounts(
        bank: bank,
        accounts: accountsByBank[bank.id] ?? const [],
      );
    }).toList();
  }

  Future<void> deleteBank(String bankId) async {
    final db = await _dbProvider.database;
    await db.delete('banks', where: 'id = ?', whereArgs: [bankId]);
  }
}
