import 'package:flutter/material.dart';

import 'package:my_money/helper/currency_converter.dart';
import 'package:my_money/helper/currency_formater.dart';

class EtbConvertedText extends StatefulWidget {
  final num amount;
  final String currency;
  final String symbol;
  final TextStyle? style;

  final String loadingText;
  final String errorText;

  final bool showDecimals;

  const EtbConvertedText({
    super.key,
    required this.amount,
    required this.currency,
    this.symbol = 'ETB',
    this.style,
    this.loadingText = '...',
    this.errorText = '--',
    this.showDecimals = true,
  });

  @override
  State<EtbConvertedText> createState() => _EtbConvertedTextState();
}

class _EtbConvertedTextState extends State<EtbConvertedText> {
  late Future<double?> _conversionFuture;

  @override
  void initState() {
    super.initState();
    _loadConversion();
  }

  @override
  void didUpdateWidget(covariant EtbConvertedText oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.amount != widget.amount ||
        oldWidget.currency != widget.currency) {
      _loadConversion();
    }
  }

  void _loadConversion() {
    _conversionFuture = CurrencyConverter.toEtb(
      amount: widget.amount,
      currency: widget.currency,
    );
  }

  @override
  Widget build(BuildContext context) {
    final normalizedCurrency = widget.currency.trim().toUpperCase();

    // Display ETB directly without API requests.
    if (normalizedCurrency == 'ETB' ||
        normalizedCurrency == 'BIRR' ||
        normalizedCurrency == 'ETHIOPIAN BIRR') {
      return Text(
        CurrencyFormatter.format(
          widget.amount,
          showDecimals: widget.showDecimals,
          symbol: widget.symbol,
        ),
        style: widget.style,
      );
    }

    return FutureBuilder<double?>(
      future: _conversionFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text(widget.loadingText, style: widget.style);
        }

        if (snapshot.hasError || snapshot.data == null) {
          return Text(widget.errorText, style: widget.style);
        }

        return Text(
          CurrencyFormatter.format(
            snapshot.data!,
            showDecimals: widget.showDecimals,
            symbol: widget.symbol,
          ),
          style: widget.style,
        );
      },
    );
  }
}
