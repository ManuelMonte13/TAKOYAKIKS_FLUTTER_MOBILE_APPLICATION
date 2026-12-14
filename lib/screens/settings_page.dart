import 'package:flutter/material.dart';
import '../widgets/dialogs.dart';
import 'package:takoyakiks/theme/app_theme.dart';

class SettingsPage extends StatelessWidget {
  final String name, email;
  final Future<void> Function() onLogout;
  const SettingsPage(
      {super.key,
      required this.name,
      required this.email,
      required this.onLogout});
  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.all(18), children: [
        const Text('Settings',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
        const SizedBox(height: 18),
        Card(
            color: Colors.white,
            child: ListTile(
                leading: const CircleAvatar(
                    backgroundColor: yellow,
                    child: Icon(Icons.person, color: red)),
                title: Text(name,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(email))),
        const SizedBox(height: 10),
        Card(
            color: Colors.white,
            child: Column(children: [
              const ListTile(
                  leading: Icon(Icons.notifications_outlined),
                  title: Text('Notifications'),
                  subtitle:
                      Text('Order updates and reservation confirmations')),
              const Divider(height: 1),
              const ListTile(
                  leading: Icon(Icons.help_outline),
                  title: Text('Help and support'),
                  subtitle: Text('Contact the Takoyakiks team for assistance')),
              const Divider(height: 1),
              const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('About Takoyakiks'),
                  subtitle: Text('Customer ordering app • Version 1.0.0'))
            ])),
        const SizedBox(height: 18),
        OutlinedButton.icon(
            onPressed: () async {
              if (!await confirm(context, 'Log out?',
                      'Your saved orders remain on this device.') ||
                  !context.mounted) {
                return;
              }
              try {
                await onLogout();
              } catch (_) {
                if (context.mounted) {
                  await notice(context, 'Logout failed', 'Please try again.',
                      error: true);
                }
              }
            },
            icon: const Icon(Icons.logout),
            label: const Text('LOG OUT'),
            style: OutlinedButton.styleFrom(
                foregroundColor: red, minimumSize: const Size.fromHeight(50)))
      ]);
}
