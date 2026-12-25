import 'package:flutter/material.dart';

class HomePageButton extends StatefulWidget {
  final Widget leading;
  const HomePageButton({super.key, required this.leading});

  @override
  State<HomePageButton> createState() => _HomePageButtonState();
}

class _HomePageButtonState extends State<HomePageButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(100),
      ),
      child: widget.leading,
    );
  }
}
