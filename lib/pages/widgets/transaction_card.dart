import 'package:flutter/material.dart';

class FintechTransactionCard extends StatelessWidget {
  final String reson;
  final String ttype;
  final String amount;
  final String date;
  const FintechTransactionCard({
    super.key,
    required this.reson,
    required this.ttype,
    required this.amount,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: ttype == "Expense"
                      ? Colors.red.withValues(alpha: 0.06)
                      : ttype == "Income"
                      ? Colors.green.withValues(alpha: 0.06)
                      : Colors.orange.withValues(alpha: 0.06),
                ),
                child: Icon(
                  ttype == "Expense"
                      ? Icons.trending_down_rounded
                      : ttype == "Income"
                      ? Icons.trending_up_rounded
                      : Icons.compare_arrows_rounded,
                  size: 32,
                  color: ttype == "Expense"
                      ? Colors.red[300]
                      : ttype == "Income"
                      ? Colors.green[300]
                      : Colors.amber[300],
                ),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reson,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    ttype,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                ttype == 'Expense'
                    ? '- $amount ETB'
                    : ttype == 'Income'
                    ? '+ $amount ETB'
                    : '⇄ $amount ETB',
                style: TextStyle(
                  color: ttype == 'Expense'
                      ? Colors.red[300]
                      : ttype == 'Income'
                      ? Colors.green[300]
                      : Colors.orange[300],
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
