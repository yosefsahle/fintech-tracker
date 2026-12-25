import 'dart:math';

import 'package:my_money/models/account_models.dart';
import 'package:my_money/models/ban_type_model.dart';
import 'package:my_money/models/bank_models.dart';
import 'package:my_money/models/currency_type_model.dart';
import 'package:my_money/repositories/account_repository.dart';
import 'package:my_money/repositories/bank_repository.dart';

class BankAccountService {
  final BankRepository _bankRepo;
  final AccountRepository _accountRepo;
  final Random _rng = Random.secure();

  BankAccountService({BankRepository? bankRepo, AccountRepository? accountRepo})
    : _bankRepo = bankRepo ?? BankRepository(),
      _accountRepo = accountRepo ?? AccountRepository();

  String _newId(String prefix) {
    final now = DateTime.now().microsecondsSinceEpoch;
    final rand = _rng.nextInt(1 << 32).toRadixString(16).padLeft(8, '0');
    return '${prefix}_${now}_$rand';
  }

  /// Step 1 of your flow: create the bank, then navigate to "Add Accounts" inside it.
  Future<BankModel> createBank({
    required String name,
    BankType bankType = BankType.primary,
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Bank name cannot be empty.');
    }

    final bank = BankModel(
      id: _newId('bank'),
      name: trimmed,
      bankType: bankType,
      createdAt: DateTime.now().millisecondsSinceEpoch,
    );
    await _bankRepo.createBank(bank);
    return bank;
  }

  /// Step 2 (repeatable): add multiple accounts under one bank.
  Future<AccountModel> addAccountToBank({
    required String bankId,
    required String
    label, // e.g., "Premium Account", "Saving Account", "USD Account"
    required String accountNumber,
    required CurrencyType currencyType,
    double initialBalanceMajor = 0,
  }) async {
    final existingBank = await _bankRepo.getBankById(bankId);
    if (existingBank == null) {
      throw StateError('Bank not found: $bankId');
    }

    final cleanLabel = label.trim();
    final cleanNumber = accountNumber.trim();
    if (cleanLabel.isEmpty || cleanNumber.isEmpty) {
      throw ArgumentError('Account label and account number are required.');
    }

    final account = AccountModel(
      id: _newId('acct'),
      bankId: bankId,
      label: cleanLabel,
      accountNumber: cleanNumber,
      currencyType: currencyType,
      balanceMinor: (initialBalanceMajor * 100).round(),
    );
    await _accountRepo.createAccount(account);
    return account;
  }

  Future<void> editBank(BankModel updated) async {
    if (updated.name.trim().isEmpty) {
      throw ArgumentError('Bank name cannot be empty.');
    }
    await _bankRepo.updateBank(updated.copyWith(name: updated.name.trim()));
  }

  Future<void> editAccount(AccountModel updated) async {
    if (updated.label.trim().isEmpty || updated.accountNumber.trim().isEmpty) {
      throw ArgumentError('Account label and account number are required.');
    }
    await _accountRepo.updateAccount(
      updated.copyWith(
        label: updated.label.trim(),
        accountNumber: updated.accountNumber.trim(),
      ),
    );
  }

  Future<List<BankWithAccounts>> viewAllBanksWithAccounts() =>
      _bankRepo.getAllBanksWithAccounts();

  Future<BankWithAccounts?> viewBankDetail(String bankId) async {
    final bank = await _bankRepo.getBankById(bankId);
    if (bank == null) return null;
    final accounts = await _accountRepo.getAccountsByBank(bankId);
    return BankWithAccounts(bank: bank, accounts: accounts);
  }

  Future<void> markBankSynced(String bankId) async {
    final bank = await _bankRepo.getBankById(bankId);
    if (bank == null) return;
    final now = DateTime.now().millisecondsSinceEpoch;
    await _bankRepo.updateBank(bank.copyWith(lastSynced: now));
  }

  Future<void> deleteBank(String bankId) => _bankRepo.deleteBank(bankId);
  Future<void> deleteAccount(String accountId) =>
      _accountRepo.deleteAccount(accountId);
}
