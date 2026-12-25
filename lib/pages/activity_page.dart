import 'package:flutter/material.dart';
import 'package:my_money/pages/widgets/activity_top_card.dart';
import 'package:my_money/pages/widgets/top_bar.dart';
import 'package:my_money/pages/widgets/transaction_card.dart';

class FintechActivity extends StatefulWidget {
  const FintechActivity({super.key});

  @override
  State<FintechActivity> createState() => _FintechActivityState();
}

class _FintechActivityState extends State<FintechActivity>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;

  final List<String> _locations = ['Cash Flows', 'Planings', 'Loans', 'Goals'];

  final List<Map<String, dynamic>> transaction = [
    {
      'reson': 'Mobile Upgrade',
      'ttype': 'Expense',
      'amount': '14,500',
      'date': '02/13/2026',
    },
    {
      'reson': 'Monthly Salary',
      'ttype': 'Income',
      'amount': '35,000',
      'date': '02/15/2026',
    },
    {
      'reson': 'Grocery Shopping',
      'ttype': 'Expense',
      'amount': '3,250',
      'date': '02/18/2026',
    },
    {
      'reson': 'Freelance Design',
      'ttype': 'Income',
      'amount': '8,500',
      'date': '02/21/2026',
    },
    {
      'reson': 'Electric & Water Bill',
      'ttype': 'Expense',
      'amount': '1,400',
      'date': '02/24/2026',
    },
    {
      'reson': 'Awash Bank',
      'ttype': 'Transfers',
      'amount': '5,000',
      'date': '03/08/2026',
    },
    {
      'reson': 'Coffee & Lunch',
      'ttype': 'Expense',
      'amount': '650',
      'date': '02/27/2026',
    },
    // 3 additional values
    {
      'reson': 'Internet Subscription',
      'ttype': 'Expense',
      'amount': '1,800',
      'date': '03/02/2026',
    },
    {
      'reson': 'Project Bonus',
      'ttype': 'Income',
      'amount': '12,000',
      'date': '03/05/2026',
    },
    {
      'reson': 'Gym Membership',
      'ttype': 'Expense',
      'amount': '2,500',
      'date': '03/08/2026',
    },
    {
      'reson': 'Telebirr',
      'ttype': 'Transfers',
      'amount': '50,000',
      'date': '03/08/2026',
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: _locations.length, vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            FintechTopBar(title: "Activities", subtitle: "your activities"),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: BorderRadius.circular(15),
              ),
              child: TabBar(
                controller: _controller,
                isScrollable: true,
                tabAlignment: TabAlignment.start,

                dividerColor: Colors.transparent,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(11),
                  color: Theme.of(context).colorScheme.secondary,
                ),

                labelPadding: const EdgeInsets.symmetric(horizontal: 16),
                tabs: _locations
                    .map((loc) => Tab(height: 40, text: loc))
                    .toList(),
              ),
            ),
            SizedBox(height: 15),
            SizedBox(
              height: 600,
              child: TabBarView(
                controller: _controller,
                children: _locations
                    .map(
                      (loc) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "$loc overview",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,

                            children: [
                              FintechActivityTopBarCard(
                                title: "Total Income",
                                amount: "45,000.00",
                                type: "income",
                              ),
                              FintechActivityTopBarCard(
                                title: "Total Expense",
                                amount: "45,000.00",
                                type: "expense",
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: BorderRadius.circular(50),
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                child: Text(
                                  "All Transactions",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: BorderRadius.circular(50),
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                child: Text(
                                  "Income",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: BorderRadius.circular(50),
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                child: Text(
                                  "Expense",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: BorderRadius.circular(50),
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                child: Text(
                                  "Transfers",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          Expanded(
                            child: ListView.builder(
                              itemCount: transaction.length,
                              itemBuilder: (BuildContext context, int index) {
                                final tran = transaction[index];
                                return FintechTransactionCard(
                                  reson: tran['reson'],
                                  ttype: tran['ttype'],
                                  amount: tran['amount'],
                                  date: tran['date'],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(15),
        ),
        child: IconButton(
          onPressed: () {},
          icon: Icon(Icons.add),
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
