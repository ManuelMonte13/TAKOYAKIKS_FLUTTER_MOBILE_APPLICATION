import 'package:flutter/material.dart';
import '../widgets/dialogs.dart';
import 'package:takoyakiks/screens/login_page.dart';
import 'package:takoyakiks/screens/shop_shell.dart';

import 'package:shared_preferences/shared_preferences.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});
  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  String? email;
  String name = 'Customer';
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _load();
    });
  }

  Future<void> _load() async {
    try {
      final p = await SharedPreferences.getInstance();
      if (!mounted) return;
      setState(() {
        email = p.getString('email');
        name = p.getString('name') ?? 'Customer';
      });
    } catch (_) {
      if (mounted) {
        await notice(
            context, 'Storage error', 'Unable to load your local profile.',
            error: true);
      }
    }
  }

  Future<void> _signedIn(String n, String e) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('email', e);
    await p.setString('name', n);
    if (!mounted) return;
    setState(() {
      email = e;
      name = n;
    });
  }

  Future<void> _logout() async {
    final p = await SharedPreferences.getInstance();
    await p.remove('email');
    await p.remove('name');
    if (!mounted) return;
    setState(() => email = null);
  }

  @override
  Widget build(BuildContext context) => email == null
      ? LoginPage(onLogin: _signedIn)
      : ShopShell(name: name, email: email!, onLogout: _logout);
}
