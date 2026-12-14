import 'package:flutter/material.dart';
import 'package:takoyakiks/theme/app_theme.dart';
import 'package:takoyakiks/models/order_record.dart';

class HistoryPage extends StatelessWidget {
  final List<OrderRecord> history;
  const HistoryPage({super.key, required this.history});
  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.fromLTRB(18, 18, 18, 90), children: [
        const Text('My Orders',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
        const Text('Your recent transactions'),
        const SizedBox(height: 14),
        if (history.isEmpty)
          const Padding(
              padding: EdgeInsets.only(top: 60),
              child: Column(children: [
                Icon(Icons.receipt_long_outlined,
                    size: 60, color: Colors.black26),
                SizedBox(height: 10),
                Text('No transactions yet.')
              ])),
        ...history.map((o) => Card(
            color: Colors.white,
            child: ExpansionTile(
                leading: const CircleAvatar(
                    backgroundColor: cream,
                    child: Icon(Icons.receipt, color: red)),
                title: Text('Order #${o.id}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${o.date.split('T').first} • ${o.status}'),
                trailing: Text('₱${o.total.toStringAsFixed(0)}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                childrenPadding: const EdgeInsets.all(16),
                children: [
                  Text(o.items),
                  const Divider(),
                  Text('${o.fulfillment} • ${o.payment}'),
                  Text('Total: ₱${o.total.toStringAsFixed(2)}'),
                  Text('Recorded payment: ₱${o.paid.toStringAsFixed(2)}'),
                  if (o.payment == 'GCash') ...[
                    Text(
                        'GCash reference: ${o.referenceNumber.isEmpty ? 'Not provided' : o.referenceNumber}'),
                    const Text('Payment reference not verified'),
                  ],
                  if (o.address.isNotEmpty) Text('Address: ${o.address}'),
                  if (o.scheduled.isNotEmpty)
                    Text(
                        'Preferred delivery: ${o.scheduled.replaceFirst('T', ' ').substring(0, 16)}'),
                  if (o.notes.isNotEmpty) Text('Notes: ${o.notes}')
                ])))
      ]);
}
