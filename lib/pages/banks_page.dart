import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:my_money/helper/currency_converter.dart';
import 'package:my_money/helper/currency_formater.dart';
import 'package:my_money/helper/date_formater.dart';
import 'package:my_money/helper/resolve_bank_image.dart';
import 'package:my_money/models/account_models.dart';
import 'package:my_money/models/ban_type_model.dart';
import 'package:my_money/models/bank_models.dart';
import 'package:my_money/pages/create_activities/create_bank_popup.dart';
import 'package:my_money/pages/create_activities/delete_confirmation_popup.dart';
import 'package:my_money/pages/details/bank_details_page.dart';
import 'package:my_money/pages/widgets/bank_card_button.dart';
import 'package:my_money/pages/widgets/bank_list_card.dart';
import 'package:my_money/pages/widgets/top_bar.dart';
import 'package:my_money/services/bank_account_service.dart';

class FintechBanks extends StatefulWidget {
  final BankAccountService service;

  FintechBanks({super.key, BankAccountService? service})
    : service = service ?? BankAccountService();
  @override
  State<FintechBanks> createState() => _FintechBanksState();
}

class _FintechBanksState extends State<FintechBanks> {
  late Future<List<BankWithAccounts>> _banksFuture;

  @override
  void initState() {
    super.initState();
    _banksFuture = widget.service.viewAllBanksWithAccounts();
  }

  Future<void> _reload() async {
    setState(() {
      _banksFuture = widget.service.viewAllBanksWithAccounts();
    });
    await _banksFuture;
  }

  Future<void> _deleteBank(String id) async {
    await widget.service.deleteBank(id);
    _reload();
  }

  Future<void> _openCreateBankPopup() async {
    final created = await showDialog<bool>(
      context: context,
      builder: (context) => CreateBankPopupDialog(service: widget.service),
    );
    if (created == true && mounted) {
      await _reload();
    }
  }

  Future<double> _calculateTotalBalanceInEtb(
    List<AccountModel> accounts,
  ) async {
    final convertedBalances = await Future.wait(
      accounts.map((account) async {
        final amount = account.balanceMinor / 100;
        final currency = account.currencyType.dbValue;

        // No conversion needed for ETB.
        if (currency.toUpperCase() == 'ETB' ||
            currency.toUpperCase() == 'BIRR') {
          return amount;
        }

        // Convert foreign currency to ETB.
        final converted = await CurrencyConverter.toEtb(
          amount: amount,
          currency: currency,
        );

        return converted ?? 0.0;
      }),
    );

    return convertedBalances.fold<double>(0.0, (sum, balance) => sum + balance);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          FintechTopBar(
            title: "Banks & Accounts",
            subtitle: "Connected Inst & Balances",
            leading: IconButton(
              onPressed: _openCreateBankPopup,
              icon: Icon(
                Icons.add_rounded,
                size: 35,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 15),

          FutureBuilder<List<BankWithAccounts>>(
            future: _banksFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(
                  child: Text('Failed to load banks: ${snapshot.error}'),
                );
              }

              final dbBanks = snapshot.data ?? const <BankWithAccounts>[];

              if (dbBanks.isEmpty) {
                return const Center(child: Text('No banks in database yet.'));
              }

              // Collect all accounts from all banks.
              final allAccounts = dbBanks
                  .expand((bank) => bank.accounts)
                  .toList();

              return FutureBuilder<double>(
                future: _calculateTotalBalanceInEtb(allAccounts),
                builder: (context, balanceSnapshot) {
                  final totalEtb = balanceSnapshot.data;

                  return Container(
                    padding: const EdgeInsets.all(20),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.grey.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Net Worth / Available Balance',
                          style: TextStyle(fontSize: 12),
                        ),

                        if (balanceSnapshot.connectionState ==
                            ConnectionState.waiting)
                          const Text(
                            'Calculating...',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        else if (balanceSnapshot.hasError || totalEtb == null)
                          const Text(
                            '-- ETB',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        else
                          Text(
                            CurrencyFormatter.format(totalEtb, symbol: 'ETB'),
                            style: const TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                        Text(
                          'across ${dbBanks.length} linked Banks',
                          style: const TextStyle(fontSize: 12),
                        ),

                        const SizedBox(height: 15),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            FintechBanksCardButton(
                              label: 'Add Account',
                              callback: () {
                                print('Add Account');
                              },
                            ),
                            FintechBanksCardButton(
                              label: 'Transfer',
                              icon: Icons.compare_arrows_rounded,
                              callback: () {},
                            ),
                            FintechBanksCardButton(
                              label: 'Sync',
                              icon: Icons.sync,
                              callback: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),

          SizedBox(height: 15),
          Expanded(
            child: FutureBuilder<List<BankWithAccounts>>(
              future: _banksFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('Failed to load banks: ${snapshot.error}'),
                  );
                }

                final dbBanks = snapshot.data ?? const <BankWithAccounts>[];
                if (dbBanks.isEmpty) {
                  return const Center(child: Text('No banks in database yet.'));
                }

                return ListView.separated(
                  itemCount: dbBanks.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemBuilder: (BuildContext context, int index) {
                    final item = dbBanks[index];
                    final bank = item.bank;

                    final accTypeLabel = switch (bank.bankType) {
                      BankType.primary => 'Primary Bank',
                      BankType.secondary => 'Secondary Bank',
                      BankType.other => 'Other Bank',
                    };

                    final lastSyncMs = bank.lastSynced;
                    final lastDateText = lastSyncMs == null
                        ? 'Never synced'
                        : formatDate(
                            DateTime.fromMillisecondsSinceEpoch(lastSyncMs),
                          );

                    final imagePath = resolveBankImage(bank.name);

                    return FutureBuilder<double>(
                      future: _calculateTotalBalanceInEtb(item.accounts),
                      builder: (context, balanceSnapshot) {
                        String amountText;

                        if (balanceSnapshot.connectionState ==
                            ConnectionState.waiting) {
                          amountText = 'Calculating...';
                        } else if (balanceSnapshot.hasError ||
                            balanceSnapshot.data == null) {
                          amountText = '-- ETB';
                        } else {
                          amountText = CurrencyFormatter.format(
                            balanceSnapshot.data!,
                          );
                        }

                        return FintechBankListCard(
                          bankName: bank.name,
                          accType: accTypeLabel,
                          amount: amountText,
                          lastdate: lastDateText,
                          image: imagePath,
                          callback: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (context) =>
                                    FintechBanksDetailPage(bank: bank),
                              ),
                            );
                          },
                          longpress: () async {
                            final confirmed = await showDeleteConfirmationDialog(
                              context,
                              title: 'Delete ${bank.name}',
                              message:
                                  'This record will be permanently removed.',
                            );

                            if (confirmed == true) {
                              _deleteBank(bank.id);
                            }
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
