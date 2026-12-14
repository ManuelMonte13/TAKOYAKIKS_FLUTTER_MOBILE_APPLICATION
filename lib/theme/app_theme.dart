import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const red = Color(0xFFB91D17);
const yellow = Color(0xFFF5C65B);
const cream = Color(0xFFFFF8EB);
const dark = Color(0xFF241A16);
const deliveryFee = 59.0;
final appTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
      seedColor: red, primary: red, secondary: yellow, surface: Colors.white),
  scaffoldBackgroundColor: cream,
  textTheme: GoogleFonts.poppinsTextTheme(),
  appBarTheme: const AppBarTheme(
      backgroundColor: cream, foregroundColor: dark, elevation: 0),
  navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: yellow.withValues(alpha: .55)),
  inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE9DFD1))),
      contentPadding: const EdgeInsets.all(16)),
  elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
          backgroundColor: red,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)))),
  dialogTheme: DialogThemeData(
      backgroundColor: cream,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24))),
);
