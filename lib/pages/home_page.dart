import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:my_money/pages/widgets/home_balance_card.dart';
import 'package:my_money/pages/widgets/home_button.dart';
import 'package:my_money/pages/widgets/text_button.dart';
import 'package:my_money/pages/widgets/top_bar.dart';
import 'package:my_money/pages/widgets/transaction_card.dart';

class FintechHome extends StatefulWidget {
  const FintechHome({super.key});

  @override
  State<FintechHome> createState() => _FintechHomeState();
}

class FinancialPoint {
  final String label;
  final double revenue;
  final double expenses;
  final double debts;
  final double balance;

  FinancialPoint({
    required this.label,
    required this.revenue,
    required this.expenses,
    required this.debts,
    required this.balance,
  });
}

final List<FinancialPoint> financialData = [
  FinancialPoint(
    label: 'Jan',
    revenue: 15200,
    expenses: 11800,
    debts: 5000,
    balance: 10000,
  ),
  FinancialPoint(
    label: 'Feb',
    revenue: 18400,
    expenses: 12100,
    debts: 5000,
    balance: 15000,
  ),
  FinancialPoint(
    label: 'Mar',
    revenue: 24900,
    expenses: 17500,
    debts: 3000,
    balance: 20000,
  ),
  FinancialPoint(
    label: 'Apr',
    revenue: 13500,
    expenses: 14200,
    debts: 23000,
    balance: 16000,
  ), // Spring dip
  FinancialPoint(
    label: 'May',
    revenue: 27800,
    expenses: 16400,
    debts: 16000,
    balance: 10000,
  ),
  FinancialPoint(
    label: 'Jun',
    revenue: 31500,
    expenses: 18900,
    debts: 16000,
    balance: 23000,
  ),
  // Summer cooldown

  // Year-end peak under 35k
];

final List<FlSpot> revenueSpots = financialData.asMap().entries.map((entry) {
  return FlSpot(entry.key.toDouble(), entry.value.revenue);
}).toList();

final List<FlSpot> expenseSpots = financialData.asMap().entries.map((entry) {
  return FlSpot(entry.key.toDouble(), entry.value.expenses);
}).toList();

final List<FlSpot> debtsSpots = financialData.asMap().entries.map((entry) {
  return FlSpot(entry.key.toDouble(), entry.value.debts);
}).toList();

final List<FlSpot> balanceSpots = financialData.asMap().entries.map((entry) {
  return FlSpot(entry.key.toDouble(), entry.value.balance);
}).toList();

class _FintechHomeState extends State<FintechHome> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          FintechTopBar(
            title: "Welcome Back",
            subtitle: "Yosef Sahle",
            leading: IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_rounded),
            ),
          ),
          SizedBox(height: 10),

          Expanded(
            child: ListView(
              children: [
                FintechHomeBalanceCard(),
                SizedBox(height: 15),
                FintechTextButton(text: "Go To Banks", onPressed: () {}),
                SizedBox(height: 30),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  height: 250,
                  child: LineChart(
                    LineChartData(
                      minX: 0,
                      minY: 0,
                      maxX: 5,
                      maxY: 35000,
                      borderData: FlBorderData(show: false),

                      titlesData: FlTitlesData(
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            interval: 1,
                            getTitlesWidget: (value, meta) {
                              final index = value.toInt();
                              if (index < 0 || index >= financialData.length)
                                return const SizedBox();
                              return Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  financialData[index].label,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      lineBarsData: [
                        // Line 1: Revenue
                        LineChartBarData(
                          spots: revenueSpots,
                          isCurved: true,
                          color: Theme.of(context).colorScheme.secondary,
                          barWidth: 2,
                          dotData: const FlDotData(show: true),
                        ),
                        LineChartBarData(
                          spots: expenseSpots,
                          isCurved: true,
                          color: Colors.red,
                          barWidth: 2,
                          dotData: const FlDotData(show: true),
                        ),

                        // Line 2: Expenses
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Text(
                      "Recent Transactions",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,

                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                FintechTransactionCard(
                  reson: 'For Mobile Fix',
                  ttype: 'Expense',
                  amount: '14530',
                  date: '12/02/23',
                ),
                FintechTransactionCard(
                  reson: 'Salary',
                  ttype: 'Income',
                  amount: '45000',
                  date: '13/03/2025',
                ),
                FintechTransactionCard(
                  reson: 'For Wifi Bill',
                  ttype: 'Expense',
                  amount: '1000',
                  date: '12/06/23',
                ),
                FintechTransactionCard(
                  reson: 'For Water Bill',
                  ttype: 'Expense',
                  amount: '600',
                  date: '12/02/23',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
