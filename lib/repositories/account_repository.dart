import 'package:my_money/database/app_database.dart';
import 'package:my_money/models/account_models.dart';
import 'package:sqflite/sqflite.dart';

class AccountRepository {
  final AppDatabase _dbProvider;

  AccountRepository({AppDatabase? dbProvider})
    : _dbProvider = dbProvider ?? AppDatabase.instance;

  Future<void> createAccount(AccountModel account) async {
    final db = await _dbProvider.database;
    await db.insert(
      'accounts',
      account.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<void> updateAccount(AccountModel account) async {
    final db = await _dbProvider.database;
    await db.update(
      'accounts',
      account.toMap(),
      where: 'id = ?',
      whereArgs: [account.id],
    );
  }

  Future<List<AccountModel>> getAccountsByBank(String bankId) async {
    final db = await _dbProvider.database;
    final rows = await db.query(
      'accounts',
      where: 'bank_id = ?',
      whereArgs: [bankId],
      orderBy: 'label ASC',
    );
    return rows.map(AccountModel.fromMap).toList();
  }

  Future<AccountModel?> getAccountById(String id) async {
    final db = await _dbProvider.database;
    final rows = await db.query(
      'accounts',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return AccountModel.fromMap(rows.first);
  }

  Future<void> deleteAccount(String id) async {
    final db = await _dbProvider.database;
    await db.delete('accounts', where: 'id = ?', whereArgs: [id]);
  }
}
