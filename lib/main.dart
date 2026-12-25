import 'package:flutter/material.dart';
import 'package:my_money/app.dart';
import 'package:my_money/theme/theme_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}
