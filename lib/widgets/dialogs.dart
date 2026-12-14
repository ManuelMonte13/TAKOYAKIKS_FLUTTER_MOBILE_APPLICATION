import 'package:flutter/material.dart';
import 'package:takoyakiks/theme/app_theme.dart';

Future<void> notice(BuildContext context, String title, String message,
    {bool error = false}) async {
  await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
            icon: Icon(error ? Icons.error_outline : Icons.check_circle_outline,
                color: error ? red : Colors.green, size: 42),
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(ctx), child: const Text('OK'))
            ],
          ));
}

Future<bool> confirm(
        BuildContext context, String title, String message) async =>
    await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
              title: Text(title),
              content: Text(message),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(ctx, false),
                    child: const Text('Cancel')),
                FilledButton(
                    onPressed: () => Navigator.pop(ctx, true),
                    child: const Text('Confirm')),
              ],
            )) ??
    false;
