import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  AppDatabase._();
  static final AppDatabase instance = AppDatabase._();

  static const String _dbName = 'my_money.db';
  static const int _dbVersion = 1;

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON;');
      },
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE banks (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            bank_type TEXT NOT NULL DEFAULT 'primary'
              CHECK (bank_type IN ('primary', 'secondary', 'other')),
            last_synced INTEGER,
            created_at INTEGER NOT NULL
          );
        ''');

        await db.execute('''
          CREATE TABLE accounts (
            id TEXT PRIMARY KEY,
            bank_id TEXT NOT NULL,
            label TEXT NOT NULL DEFAULT 'Main Account',
            account_number TEXT NOT NULL,
            currency_type TEXT NOT NULL DEFAULT 'Birr'
              CHECK (currency_type IN ('birr', 'usd', 'euro', 'Other')),
            balance_minor INTEGER NOT NULL DEFAULT 0,
            last_synced INTEGER,
            FOREIGN KEY (bank_id) REFERENCES banks(id) ON DELETE CASCADE
          );
        ''');

        await db.execute(
          'CREATE INDEX idx_accounts_bank_id ON accounts(bank_id);',
        );
        await db.execute('''
          CREATE UNIQUE INDEX idx_accounts_bank_label_curr
            ON accounts(bank_id, account_number, currency_type);
        ''');
      },
    );
  }
}
