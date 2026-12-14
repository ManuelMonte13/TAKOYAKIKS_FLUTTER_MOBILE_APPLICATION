import 'package:flutter/material.dart';
import 'package:takoyakiks/widgets/dialogs.dart';

class CreateAccountPage extends StatefulWidget {
  final Future<void> Function(String, String) onCreate;
  const CreateAccountPage({super.key, required this.onCreate});
  @override
  State<CreateAccountPage> createState() => _CreateAccountPageState();
}

class _CreateAccountPageState extends State<CreateAccountPage> {
  final n = TextEditingController(),
      e = TextEditingController(),
      p = TextEditingController(),
      c = TextEditingController();
  bool busy = false;
  @override
  void dispose() {
    n.dispose();
    e.dispose();
    p.dispose();
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Create account')),
      body: ListView(padding: const EdgeInsets.all(22), children: [
        const Text('Join Takoyakiks!',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 18),
        TextField(
            controller: n,
            decoration: const InputDecoration(labelText: 'Full name')),
        const SizedBox(height: 12),
        TextField(
            controller: e,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Email address')),
        const SizedBox(height: 12),
        TextField(
            controller: p,
            obscureText: true,
            decoration: const InputDecoration(
                labelText: 'Password (at least 6 characters)')),
        const SizedBox(height: 12),
        TextField(
            controller: c,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Confirm password')),
        const SizedBox(height: 22),
        ElevatedButton(
            onPressed: busy
                ? null
                : () async {
                    if (n.text.trim().isEmpty ||
                        !e.text.contains('@') ||
                        p.text.length < 6 ||
                        p.text != c.text) {
                      await notice(context, 'Check your details',
                          'Enter your name, valid email and matching passwords of at least six characters.',
                          error: true);
                      return;
                    }
                    if (!await confirm(context, 'Create demo profile?',
                            'Save your name and email on this device?') ||
                        !mounted ||
                        !context.mounted) {
                      return;
                    }
                    setState(() => busy = true);
                    try {
                      await widget.onCreate(n.text.trim(), e.text.trim());
                      if (!context.mounted) {
                        return;
                      }
                      await notice(context, 'Profile created',
                          'Your local demo profile is ready.');
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                    } catch (_) {
                      if (context.mounted) {
                        await notice(
                            context, 'Unable to save', 'Please try again.',
                            error: true);
                      }
                    } finally {
                      if (mounted) setState(() => busy = false);
                    }
                  },
            child: const Text('CREATE ACCOUNT'))
      ]));
}
