import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_money/helper/hexToColor.dart';

ThemeData lightMode = ThemeData(
  textTheme: GoogleFonts.interTextTheme(ThemeData.light().textTheme),
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    surface: hexToColor('#f8fafc'),
    primary: hexToColor('#e6ebf5'),
    secondary: hexToColor('#3b5bdb'),
  ),
);

ThemeData darkMode = ThemeData(
  textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    surface: hexToColor('#111318'),
    primary: hexToColor('#1d212b'),
    secondary: hexToColor('#5c7cfa'),
  ),
);
