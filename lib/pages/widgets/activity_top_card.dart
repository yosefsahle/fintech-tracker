import 'package:flutter/material.dart';

class FintechActivityTopBarCard extends StatelessWidget {
  final String title;
  final String amount;
  final String type;
  const FintechActivityTopBarCard({
    super.key,
    required this.title,
    required this.amount,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      width: MediaQuery.of(context).size.width * 0.45,

      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        border: Border.all(color: Colors.grey.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 12)),
              Text(
                "${type == 'income' ? '+' : '-'} $amount",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Icon(
            type == "income"
                ? Icons.trending_up_rounded
                : Icons.trending_down_rounded,
            color: type == "income" ? Colors.green[300] : Colors.red[300],
          ),
        ],
      ),
    );
  }
}
