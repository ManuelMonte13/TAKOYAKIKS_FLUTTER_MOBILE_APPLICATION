import 'package:flutter/material.dart';
import 'package:takoyakiks/widgets/dialogs.dart';

import 'package:takoyakiks/screens/forgot_page.dart';
import 'package:takoyakiks/screens/create_account_page.dart';

class LoginPage extends StatefulWidget {
  final Future<void> Function(String, String) onLogin;
  const LoginPage({super.key, required this.onLogin});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final email = TextEditingController(), pass = TextEditingController();
  bool hide = true;
  bool busy = false;
  @override
  void dispose() {
    email.dispose();
    pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      body: SafeArea(
          child: Center(
              child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Image.asset('assets/takoyakiks_logo.png',
                                height: 170,
                                width: double.infinity,
                                fit: BoxFit.contain)),
                        const SizedBox(height: 8),
                        const Text('Your Japanese street-food favorites.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.black54)),
                        const SizedBox(height: 30),
                        const Text('Welcome back!',
                            style: TextStyle(
                                fontSize: 25, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        TextField(
                            controller: email,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                                labelText: 'Email address',
                                prefixIcon: Icon(Icons.email_outlined))),
                        const SizedBox(height: 12),
                        TextField(
                            controller: pass,
                            obscureText: hide,
                            decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: const Icon(Icons.lock_outline),
                                suffixIcon: IconButton(
                                    icon: Icon(hide
                                        ? Icons.visibility
                                        : Icons.visibility_off),
                                    onPressed: () =>
                                        setState(() => hide = !hide)))),
                        Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                                onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            ForgotPage(email: email.text))),
                                child: const Text('Forgot password?'))),
                        ElevatedButton(
                            onPressed: busy
                                ? null
                                : () async {
                                    if (!email.text.contains('@') ||
                                        pass.text.trim().isEmpty) {
                                      await notice(context, 'Invalid login',
                                          'Enter a valid email address and password.',
                                          error: true);
                                      return;
                                    }
                                    setState(() => busy = true);
                                    try {
                                      await widget.onLogin(
                                          email.text.split('@').first,
                                          email.text.trim());
                                    } catch (_) {
                                      if (context.mounted) {
                                        await notice(context, 'Login failed',
                                            'Please try again.',
                                            error: true);
                                      }
                                    } finally {
                                      if (mounted) setState(() => busy = false);
                                    }
                                  },
                            child: const Text('LOG IN')),
                        const SizedBox(height: 12),
                        OutlinedButton(
                            onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => CreateAccountPage(
                                        onCreate: widget.onLogin))),
                            child: const Text('CREATE AN ACCOUNT')),
                        const SizedBox(height: 14),
                        const Text(
                            'Demo app: create an account or enter any valid email and password.',
                            textAlign: TextAlign.center,
                            style:
                                TextStyle(fontSize: 12, color: Colors.black54))
                      ])))));
}
