import 'package:flutter/material.dart';
import 'package:my_money/pages/activity_page.dart';
import 'package:my_money/pages/banks_page.dart';
import 'package:my_money/pages/home_page.dart';
import 'package:my_money/pages/profile_page.dart';
import 'package:my_money/pages/reports_page.dart';

class FintechMainNavigatorPage extends StatefulWidget {
  const FintechMainNavigatorPage({super.key});

  @override
  State<FintechMainNavigatorPage> createState() =>
      _FintechMainNavigatorPageState();
}

class _FintechMainNavigatorPageState extends State<FintechMainNavigatorPage> {
  int _curentIndex = 0;

  List<Widget> body = [
    FintechHome(),
    FintechActivity(),
    FintechBanks(),
    FintechReports(),
    FintechProfile(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: Center(child: body[_curentIndex]),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _curentIndex,
        onTap: (int newIndex) {
          setState(() {
            _curentIndex = newIndex;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_rounded,
              color: _curentIndex == 0
                  ? Theme.of(context).colorScheme.secondary
                  : Theme.of(context).colorScheme.primary,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.all_inbox,
              color: _curentIndex == 1
                  ? Theme.of(context).colorScheme.secondary
                  : Theme.of(context).colorScheme.primary,
            ),
            label: 'Activities',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.account_balance_rounded,
              color: _curentIndex == 2
                  ? Theme.of(context).colorScheme.secondary
                  : Theme.of(context).colorScheme.primary,
            ),
            label: 'Banks',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.file_present_rounded,
              color: _curentIndex == 3
                  ? Theme.of(context).colorScheme.secondary
                  : Theme.of(context).colorScheme.primary,
            ),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
              color: _curentIndex == 4
                  ? Theme.of(context).colorScheme.secondary
                  : Theme.of(context).colorScheme.primary,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
