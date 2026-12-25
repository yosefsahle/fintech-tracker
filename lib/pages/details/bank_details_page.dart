import 'package:flutter/material.dart';
import 'package:my_money/helper/currency_converted_text.dart';
import 'package:my_money/helper/currency_converter.dart';
import 'package:my_money/helper/currency_formater.dart';
import 'package:my_money/helper/resolve_bank_image.dart';
import 'package:my_money/models/account_models.dart';
import 'package:my_money/models/bank_models.dart';
import 'package:my_money/models/currency_type_model.dart';
import 'package:my_money/pages/widgets/bank_card_button.dart';
import 'package:my_money/pages/widgets/top_bar.dart';
import 'package:my_money/services/bank_account_service.dart';

class FintechBanksDetailPage extends StatefulWidget {
  final BankModel bank;
  final BankAccountService service;

  FintechBanksDetailPage({
    super.key,
    required this.bank,
    BankAccountService? service,
  }) : service = service ?? BankAccountService();

  @override
  State<FintechBanksDetailPage> createState() => _FintechBanksDetailPageState();
}

class _FintechBanksDetailPageState extends State<FintechBanksDetailPage> {
  late Future<BankWithAccounts?> _detailFuture;

  @override
  void initState() {
    super.initState();
    _detailFuture = widget.service.viewBankDetail(widget.bank.id);
  }

  Future<void> _reload() async {
    setState(() {
      _detailFuture = widget.service.viewBankDetail(widget.bank.id);
    });
    await _detailFuture;
  }

  String _formatMinor(int minor, CurrencyType currency) {
    final value = (minor / 100).toStringAsFixed(2);
    final suffix = switch (currency) {
      CurrencyType.birr => 'ETB',
      CurrencyType.usd => 'USD',
      CurrencyType.euro => 'EUR',
      CurrencyType.other => 'OTHER',
    };
    return '$value $suffix';
  }

  Widget _buildAccountField({
    required BuildContext context,
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 9),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: theme.colorScheme.onSurfaceVariant.withOpacity(0.6),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
            prefixIcon: Icon(
              icon,
              size: 20,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            filled: true,
            fillColor: theme.colorScheme.surfaceContainerHighest.withOpacity(
              0.35,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.dividerColor.withOpacity(0.5),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.dividerColor.withOpacity(0.5),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: theme.colorScheme.primary,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _openAddAccountDialog() async {
    final labelCtrl = TextEditingController();
    final numberCtrl = TextEditingController();
    final balanceCtrl = TextEditingController(text: '0');
    var currency = CurrencyType.birr;

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => Container(
          padding: EdgeInsets.only(
            left: 24,
            right: 24,
            top: 12,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          decoration: BoxDecoration(
            color: Theme.of(ctx).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Drag handle
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Theme.of(
                        ctx,
                      ).colorScheme.onSurface.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Header
                Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Theme.of(ctx).colorScheme.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.account_balance_outlined,
                        color: Theme.of(ctx).colorScheme.secondary,
                        size: 23,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Add Account',
                            style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.4,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Enter your bank account details',
                            style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                              color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      style: IconButton.styleFrom(
                        backgroundColor: Theme.of(
                          ctx,
                        ).colorScheme.surfaceContainerHighest.withOpacity(0.6),
                      ),
                      icon: const Icon(Icons.close, size: 30),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // Account label
                _buildAccountField(
                  context: ctx,
                  controller: labelCtrl,
                  label: 'Account Name',
                  hint: 'e.g. Saving Account',
                  icon: Icons.label_outline,
                ),

                const SizedBox(height: 18),

                // Account number
                _buildAccountField(
                  context: ctx,
                  controller: numberCtrl,
                  label: 'Account Number',
                  hint: 'Enter account number',
                  icon: Icons.numbers_rounded,
                ),

                const SizedBox(height: 18),

                // Opening balance
                _buildAccountField(
                  context: ctx,
                  controller: balanceCtrl,
                  label: 'Opening Balance',
                  hint: '0.00',
                  icon: Icons.account_balance_wallet_outlined,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                ),

                const SizedBox(height: 18),

                // Currency
                Text(
                  'Currency',
                  style: Theme.of(
                    ctx,
                  ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 9),

                DropdownButtonFormField<CurrencyType>(
                  value: currency,
                  isExpanded: true,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.currency_exchange_rounded),
                    hintText: 'Select currency',
                    filled: true,
                    fillColor: Theme.of(
                      ctx,
                    ).colorScheme.surfaceContainerHighest.withOpacity(0.35),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Theme.of(ctx).dividerColor.withOpacity(0.5),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Theme.of(ctx).dividerColor.withOpacity(0.5),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Theme.of(ctx).colorScheme.primary,
                        width: 1.5,
                      ),
                    ),
                  ),
                  items: CurrencyType.values
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(
                            c.dbValue,
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) {
                      setDialogState(() => currency = v);
                    }
                  },
                ),

                const SizedBox(height: 28),

                // Actions
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: FilledButton.icon(
                        onPressed: () async {
                          try {
                            await widget.service.addAccountToBank(
                              bankId: widget.bank.id,
                              label: labelCtrl.text,
                              accountNumber: numberCtrl.text,
                              currencyType: currency,
                              initialBalanceMajor:
                                  double.tryParse(balanceCtrl.text) ?? 0,
                            );

                            if (ctx.mounted) {
                              Navigator.pop(ctx, true);
                            }
                          } catch (e) {
                            if (ctx.mounted) {
                              ScaffoldMessenger.of(ctx).showSnackBar(
                                SnackBar(content: Text(e.toString())),
                              );
                            }
                          }
                        },
                        icon: const Icon(Icons.add_rounded, size: 19),
                        label: const Text('Save Account'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.secondary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (saved == true && mounted) {
      await _reload();
    }
  }

  Future<void> _openAdjustBalanceDialog(AccountModel account) async {
    final amountCtrl = TextEditingController();
    var isDeposit = true;

    final updated = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Update Balance · ${account.label}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Add (+)')),
                  ButtonSegment(value: false, label: Text('Subtract (-)')),
                ],
                selected: {isDeposit},
                onSelectionChanged: (set) {
                  setDialogState(() => isDeposit = set.first);
                },
              ),
              const SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Amount (${account.currencyType.dbValue})',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll<Color>(
                  Theme.of(context).colorScheme.secondary,
                ),
                shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              onPressed: () async {
                final major = double.tryParse(amountCtrl.text.trim());
                if (major == null || major <= 0) return;
                final deltaMinor = (major * 100).round();
                final nextMinor = isDeposit
                    ? account.balanceMinor + deltaMinor
                    : account.balanceMinor - deltaMinor;

                await widget.service.editAccount(
                  account.copyWith(balanceMinor: nextMinor),
                );
                if (ctx.mounted) Navigator.pop(ctx, true);
              },
              child: const Text('Apply'),
            ),
          ],
        ),
      ),
    );

    if (updated == true && mounted) {
      await _reload();
    }
  }

  Future<void> _openEditAccountDialog(AccountModel account) async {
    final labelCtrl = TextEditingController(text: account.label);
    final numberCtrl = TextEditingController(text: account.accountNumber);
    var currency = account.currencyType;

    final updated = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Edit Account'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: labelCtrl,
                decoration: const InputDecoration(labelText: 'Label'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: numberCtrl,
                decoration: const InputDecoration(labelText: 'Account number'),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<CurrencyType>(
                value: currency,
                decoration: const InputDecoration(labelText: 'Currency'),
                items: CurrencyType.values
                    .map(
                      (c) => DropdownMenuItem(value: c, child: Text(c.dbValue)),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) setDialogState(() => currency = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                await widget.service.editAccount(
                  account.copyWith(
                    label: labelCtrl.text,
                    accountNumber: numberCtrl.text,
                    currencyType: currency,
                  ),
                );
                if (ctx.mounted) Navigator.pop(ctx, true);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (updated == true && mounted) {
      await _reload();
    }
  }

  Future<void> _deleteAccount(AccountModel account) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Account?'),
        content: Text('Remove "${account.label}" (${account.accountNumber})?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await widget.service.deleteAccount(account.id);
      if (mounted) await _reload();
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
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SafeArea(
          child: FutureBuilder<BankWithAccounts?>(
            future: _detailFuture,
            builder: (context, snapshot) {
              final detail = snapshot.data;
              final bank = detail?.bank ?? widget.bank;
              final accounts = detail?.accounts ?? const <AccountModel>[];

              return FutureBuilder<double>(
                future: _calculateTotalBalanceInEtb(accounts),
                builder: (context, balanceSnapshot) {
                  final totalText = balanceSnapshot.data;

                  return Column(
                    children: [
                      FintechTopBar(
                        title: bank.name,
                        subtitle: bank.bankType.name,
                        image: resolveBankImage(bank.name),
                      ),
                      const SizedBox(height: 15),
                      Container(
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
                            Text(
                              'Available Balance in ${bank.name}',
                              style: const TextStyle(fontSize: 12),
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
                            else if (balanceSnapshot.hasError ||
                                totalText == null)
                              const Text(
                                '-- ETB',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            else
                              Text(
                                CurrencyFormatter.format(
                                  totalText,
                                  symbol: 'ETB',
                                ),
                                style: const TextStyle(
                                  fontSize: 34,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                            Text(
                              'across ${accounts.length} Accounts',
                              style: const TextStyle(fontSize: 12),
                            ),

                            const SizedBox(height: 15),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                FintechBanksCardButton(
                                  label: 'Add Account',
                                  callback: _openAddAccountDialog,
                                  width:
                                      MediaQuery.of(context).size.width * 0.39,
                                ),
                                FintechBanksCardButton(
                                  label: 'Refresh',
                                  icon: Icons.sync,
                                  width:
                                      MediaQuery.of(context).size.width * 0.39,
                                  callback: _reload,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),

                      Expanded(child: _buildAccountsList(snapshot, accounts)),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildAccountsList(
    AsyncSnapshot<BankWithAccounts?> snapshot,
    List<AccountModel> accounts,
  ) {
    if (snapshot.connectionState == ConnectionState.waiting &&
        snapshot.data == null) {
      return const Center(child: CircularProgressIndicator());
    }

    if (snapshot.hasError) {
      return Center(child: Text('Failed to load accounts: ${snapshot.error}'));
    }

    if (accounts.isEmpty) {
      return const Center(
        child: Text('No accounts yet. Tap Add Account to create one.'),
      );
    }

    return RefreshIndicator(
      onRefresh: _reload,
      child: ListView.separated(
        itemCount: accounts.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final acc = accounts[index];

          return Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Theme.of(context).dividerColor.withOpacity(0.13),
              ),
            ),
            child: Material(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _openAdjustBalanceDialog(acc),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 13,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Account header
                      Row(
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.account_balance_wallet_rounded,
                              size: 30,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          ),
                          const SizedBox(width: 11),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  acc.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  acc.accountNumber,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Theme.of(context).hintColor,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(7),
                            ),
                            child: Text(
                              acc.currencyType.dbValue.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: Theme.of(context).colorScheme.secondary,
                              ),
                            ),
                          ),

                          const SizedBox(width: 2),

                          PopupMenuButton<String>(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 40,
                              minHeight: 40,
                            ),
                            iconSize: 21,
                            icon: Icon(
                              Icons.more_vert_rounded,
                              color: Theme.of(context).hintColor,
                            ),
                            onSelected: (value) {
                              if (value == 'balance') {
                                _openAdjustBalanceDialog(acc);
                              }
                              if (value == 'edit') {
                                _openEditAccountDialog(acc);
                              }
                              if (value == 'delete') {
                                _deleteAccount(acc);
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                value: 'balance',
                                child: Text('Adjust Balance'),
                              ),
                              PopupMenuItem(
                                value: 'edit',
                                child: Text('Edit Account'),
                              ),
                              PopupMenuItem(
                                value: 'delete',
                                child: Text('Delete Account'),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Balance and ETB equivalent
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _formatMinor(
                                    acc.balanceMinor,
                                    acc.currencyType,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.6,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                acc.currencyType.dbValue == 'birr'
                                    ? SizedBox.shrink()
                                    : EtbConvertedText(
                                        amount: acc.balanceMinor / 100,
                                        currency: acc.currencyType.dbValue,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                          color: Theme.of(context).hintColor,
                                        ),
                                      ),
                              ],
                            ),
                          ),

                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 13,
                            color: Theme.of(context).hintColor.withOpacity(0.6),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
