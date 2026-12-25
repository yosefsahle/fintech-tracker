import 'package:flutter/material.dart';
import 'package:my_money/pages/widgets/home_button.dart';

class FintechHomeBalanceCard extends StatelessWidget {
  const FintechHomeBalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15),
      height: 190,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text("Total Balance"),
          Text(
            "102,560.00 ETB",
            style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              HomePageButton(
                leading: IconButton(
                  icon: Icon(
                    Icons.upload_rounded,
                    color: Theme.of(context).colorScheme.secondary,
                    size: 32,
                  ),
                  onPressed: () {},
                ),
              ),
              HomePageButton(
                leading: IconButton(
                  icon: Icon(
                    Icons.download_rounded,
                    color: Theme.of(context).colorScheme.secondary,
                    size: 32,
                  ),
                  onPressed: () {},
                ),
              ),
              HomePageButton(
                leading: IconButton(
                  icon: Icon(
                    Icons.bar_chart_rounded,
                    color: Theme.of(context).colorScheme.secondary,
                    size: 32,
                  ),
                  onPressed: () {},
                ),
              ),
              HomePageButton(
                leading: IconButton(
                  icon: Icon(
                    Icons.settings_rounded,
                    color: Theme.of(context).colorScheme.secondary,
                    size: 32,
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
