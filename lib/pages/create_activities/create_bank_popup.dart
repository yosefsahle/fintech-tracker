import 'package:flutter/material.dart';
import 'package:my_money/helper/banks_list.dart';
import 'package:my_money/models/ban_type_model.dart';
import 'package:my_money/services/bank_account_service.dart';

class CreateBankPopupDialog extends StatefulWidget {
  final BankAccountService service;

  const CreateBankPopupDialog({required this.service});

  @override
  State<CreateBankPopupDialog> createState() => CreateBankPopupDialogState();
}

class CreateBankPopupDialogState extends State<CreateBankPopupDialog> {
  late String _selectedBankName;
  BankType _bankType = BankType.primary;
  bool _saving = false;

  String _bankName(Map<dynamic, dynamic> item) =>
      (item['name'] ?? item['bankName'] ?? '').toString();

  String _bankImage(Map<dynamic, dynamic> item) =>
      ('assets/images/banks/${item['abr']}.png' ?? '').toString();

  @override
  void initState() {
    super.initState();
    final bankOptions = List<dynamic>.from(banks);
    if (bankOptions.isNotEmpty && bankOptions.first is Map) {
      _selectedBankName = _bankName(bankOptions.first as Map<dynamic, dynamic>);
    } else {
      _selectedBankName = '';
    }
  }

  Future<void> _save() async {
    if (_selectedBankName.isEmpty) return;
    setState(() => _saving = true);
    try {
      await widget.service.createBank(
        name: _selectedBankName,
        bankType: _bankType,
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to create bank: $e')));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bankOptions = List<dynamic>.from(banks).whereType().toList();

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.account_balance_rounded),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Create Bank',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  onPressed: _saving
                      ? null
                      : () => Navigator.of(context).pop(false),
                  icon: const Icon(Icons.close_rounded),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Select Bank',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: _selectedBankName.isEmpty ? null : _selectedBankName,
              isExpanded: true,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: bankOptions.map((item) {
                final name = _bankName(item);
                final imagePath = _bankImage(item);
                return DropdownMenuItem<String>(
                  value: name,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: imagePath.isNotEmpty
                            ? Image.asset(
                                imagePath,
                                width: 28,
                                height: 28,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Icon(Icons.account_balance, size: 24),
                              )
                            : const Icon(Icons.account_balance, size: 24),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(name, overflow: TextOverflow.ellipsis),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: _saving
                  ? null
                  : (value) {
                      if (value != null) {
                        setState(() => _selectedBankName = value);
                      }
                    },
            ),
            const SizedBox(height: 14),
            const Text(
              'Bank Type',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            DropdownButtonFormField<BankType>(
              value: _bankType,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: BankType.values
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Text(
                        type.name[0].toUpperCase() + type.name.substring(1),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: _saving
                  ? null
                  : (value) {
                      if (value != null) setState(() => _bankType = value);
                    },
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    style: ButtonStyle(
                      shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      backgroundColor: WidgetStatePropertyAll<Color>(
                        Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    onPressed: _saving ? null : _save,
                    child: _saving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Create'),
                  ),
                ),
                // const SizedBox(width: 12),
                // Expanded(
                //   child: OutlinedButton(
                //     style: ButtonStyle(
                //       foregroundColor: WidgetStatePropertyAll<Color>(
                //         Colors.red.withValues(alpha: 0.6),
                //       ), // Text & icon color
                //       side: WidgetStatePropertyAll<BorderSide>(
                //         BorderSide(
                //           color: Colors.red.withValues(
                //             alpha: 0.4,
                //           ), // Outline color
                //           width:
                //               1.5, // Optional: outline thickness (default is 1.0)
                //         ),
                //       ),
                //       shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                //         RoundedRectangleBorder(
                //           borderRadius: BorderRadius.circular(12),
                //         ),
                //       ),
                //     ),
                //     onPressed: _saving
                //         ? null
                //         : () => Navigator.of(context).pop(false),
                //     child: const Text('Cancel'),
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
