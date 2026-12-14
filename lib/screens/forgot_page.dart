import 'package:flutter/material.dart';
import 'package:takoyakiks/widgets/dialogs.dart';

class ForgotPage extends StatefulWidget {
  final String email;
  const ForgotPage({super.key, required this.email});
  @override
  State<ForgotPage> createState() => _ForgotPageState();
}

class _ForgotPageState extends State<ForgotPage> {
  late final c = TextEditingController(text: widget.email);
  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(title: const Text('Reset password')),
      body: Padding(
          padding: const EdgeInsets.all(22),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Text('Forgot your password?',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Enter the email address linked to your account.'),
            const SizedBox(height: 20),
            TextField(
                controller: c,
                decoration: const InputDecoration(labelText: 'Email address')),
            const Spacer(),
            ElevatedButton(
                onPressed: () async {
                  if (!c.text.contains('@') || !c.text.contains('.')) {
                    await notice(context, 'Invalid email',
                        'Enter a valid email address.',
                        error: true);
                    return;
                  }
                  await notice(context, 'Demo password reset',
                      'No email is sent in this local prototype. A live authentication service is required.');
                },
                child: const Text('CONTINUE'))
          ])));
}
