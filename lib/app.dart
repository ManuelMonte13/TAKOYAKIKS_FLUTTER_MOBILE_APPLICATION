import 'package:flutter/material.dart';
import 'package:takoyakiks/theme/app_theme.dart';
import 'package:takoyakiks/screens/auth_gate.dart';

class TakoyakiksApp extends StatelessWidget {
  const TakoyakiksApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Takoyakiks',
        debugShowCheckedModeBanner: false,
        theme: appTheme,
        home: const AuthGate(),
      );
}
