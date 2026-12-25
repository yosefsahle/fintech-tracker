import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_money/pages/constant/main_navigator.dart';
import 'package:my_money/pages/home_page.dart';

class FintechSplash extends StatefulWidget {
  const FintechSplash({super.key});

  @override
  State<FintechSplash> createState() => _FintechSplashState();
}

class _FintechSplashState extends State<FintechSplash>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    Future.delayed(Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => FintechMainNavigatorPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Fintech Splash Screen", style: TextStyle(fontSize: 30)),
          ],
        ),
      ),
    );
  }
}
