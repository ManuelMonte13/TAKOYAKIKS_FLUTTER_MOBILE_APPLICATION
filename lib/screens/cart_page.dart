import 'package:flutter/material.dart';
import 'package:takoyakiks/theme/app_theme.dart';
import 'package:takoyakiks/widgets/dialogs.dart';
import 'package:takoyakiks/models/cart_line.dart';
import 'package:takoyakiks/models/order_record.dart';
import 'package:takoyakiks/data/menu.dart';

class CartPage extends StatefulWidget {
  final List<CartLine> cart;
  final VoidCallback onChanged;
  final Future<void> Function(OrderRecord) onComplete;
  final bool scheduledInitially;
  const CartPage(
      {super.key,
      required this.cart,
      required this.onChanged,
      required this.onComplete,
      this.scheduledInitially = false});
  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late String fulfillment =
      widget.scheduledInitially ? 'Scheduled delivery' : 'Pickup';
  String payment = 'Cash';
  final address = TextEditingController();
  final notes = TextEditingController();
  final reference = TextEditingController();
  DateTime? date;
  TimeOfDay? time;
  bool busy = false;
  bool get delivery => fulfillment != 'Pickup';
  bool get scheduled => fulfillment == 'Scheduled delivery';
  double get subtotal => widget.cart.fold<double>(0, (a, b) => a + b.total);
  double get total => subtotal + (delivery ? deliveryFee : 0);
  double get due => delivery ? total : total / 2;
  @override
  void dispose() {
    address.dispose();
    notes.dispose();
    reference.dispose();
    super.dispose();
  }

  Future<void> pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
        context: context,
        firstDate: now,
        lastDate: now.add(const Duration(days: 90)),
        initialDate: date ?? now);
    if (picked != null && mounted) setState(() => date = picked);
  }

  Future<void> pickTime() async {
    final picked = await showTimePicker(
        context: context, initialTime: time ?? TimeOfDay.now());
    if (picked != null && mounted) setState(() => time = picked);
  }

  Future<void> placeOrder() async {
    if (busy) return;
    if (widget.cart.isEmpty) {
      await notice(context, 'Empty cart', 'Add food before checking out.',
          error: true);
      return;
    }
    if (delivery && address.text.trim().isEmpty) {
      await notice(
          context, 'Address required', 'Enter your complete delivery address.',
          error: true);
      return;
    }
    final ref = payment == 'GCash' ? reference.text.trim() : '';
    if (payment == 'GCash' && ref.isEmpty) {
      await notice(context, 'Reference number required',
          'Enter the reference number from your GCash transaction.',
          error: true);
      return;
    }
    if (payment == 'GCash' && !RegExp(r'^[0-9]{8,20}$').hasMatch(ref)) {
      await notice(context, 'Invalid reference number',
          'Enter 8 to 20 digits without spaces or symbols.',
          error: true);
      return;
    }
    DateTime? slot;
    if (scheduled) {
      if (date == null || time == null) {
        await notice(
            context, 'Schedule required', 'Choose a delivery date and time.',
            error: true);
        return;
      }
      slot = DateTime(
          date!.year, date!.month, date!.day, time!.hour, time!.minute);
      if (!slot.isAfter(DateTime.now())) {
        await notice(
            context, 'Invalid schedule', 'Choose a future delivery time.',
            error: true);
        return;
      }
    }
    final amount = total;
    final requiredPayment = due;
    final now = DateTime.now();
    final order = OrderRecord(
        'TK${now.millisecondsSinceEpoch}',
        widget.cart
            .map((x) =>
                '${x.qty}x ${x.product.name}${x.extras.isEmpty ? '' : ' (+${x.extras.keys.join(', ')})'}')
            .join(', '),
        'Pending',
        fulfillment,
        payment,
        now.toIso8601String(),
        amount,
        0,
        address: delivery ? address.text.trim() : '',
        notes: notes.text.trim(),
        scheduled: slot?.toIso8601String() ?? '',
        referenceNumber: ref);
    setState(() => busy = true);
    try {
      if (!await confirm(context, 'Confirm order?',
              '$fulfillment • $payment\nTotal: ₱${amount.toStringAsFixed(2)}\n${slot == null ? '' : 'Delivery: ${date!.month}/${date!.day}/${date!.year} ${time!.format(context)}\n'}${ref.isEmpty ? '' : 'GCash reference: $ref\n'}Save this order locally?') ||
          !mounted) {
        return;
      }
      if (slot != null && !slot.isAfter(DateTime.now())) {
        await notice(context, 'Schedule expired', 'Choose a later time.',
            error: true);
        return;
      }
      await widget.onComplete(order);
      if (!mounted) return;
      await notice(context, 'Order saved!',
          'Order ${order.id} is pending. Amount due now: ₱${requiredPayment.toStringAsFixed(2)}. ${ref.isEmpty ? '' : 'GCash reference: $ref. '}No payment or delivery has been confirmed.');
      if (mounted) {
        setState(() => busy = false);
        Navigator.pop(context);
      }
    } catch (_) {
      if (mounted) {
        await notice(context, 'Order not saved',
            'Please retry. Your cart has been retained.',
            error: true);
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Widget choices(
          List<String> values, String current, ValueChanged<String> change) =>
      Column(
          children: values
              .map((v) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      child: ListTile(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                              side: BorderSide(
                                  color: current == v
                                      ? red
                                      : const Color(0xFFE9DFD1))),
                          leading: Icon(
                              current == v
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_unchecked,
                              color: red),
                          title: Text(v,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w600)),
                          onTap: busy ? null : () => change(v)))))
              .toList());
  Widget amountRow(String label, double value) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(children: [
        Expanded(child: Text(label)),
        Text('₱${value.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.bold))
      ]));
  @override
  Widget build(BuildContext context) => PopScope(
      canPop: !busy,
      child: Scaffold(
        appBar: AppBar(title: Text(scheduled ? 'Scheduled order' : 'Checkout')),
        bottomNavigationBar: widget.cart.isEmpty
            ? null
            : SafeArea(
                child: Container(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                    color: Colors.white,
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          amountRow('Amount due', due),
                          const SizedBox(height: 8),
                          ElevatedButton(
                              onPressed: busy ? null : placeOrder,
                              child: Text(busy
                                  ? 'Processing…'
                                  : scheduled
                                      ? 'CONFIRM SCHEDULED ORDER'
                                      : 'CONFIRM ORDER'))
                        ]))),
        body: widget.cart.isEmpty
            ? const Center(child: Text('Your cart is empty. Browse our menu!'))
            : ListView(padding: const EdgeInsets.all(18), children: [
                const Text('01  •  Your selections',
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                ...widget.cart.map((line) => Card(
                    color: Colors.white,
                    child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(line.product.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17)),
                              amountRow('Item total', line.total),
                              Row(children: [
                                IconButton(
                                    onPressed: busy || line.qty <= 1
                                        ? null
                                        : () {
                                            setState(() => line.qty--);
                                            widget.onChanged();
                                          },
                                    icon: const Icon(
                                        Icons.remove_circle_outline)),
                                Text('${line.qty}'),
                                IconButton(
                                    onPressed: busy || line.qty >= 99
                                        ? null
                                        : () {
                                            setState(() => line.qty++);
                                            widget.onChanged();
                                          },
                                    icon: const Icon(Icons.add_circle_outline)),
                                const Spacer(),
                                TextButton(
                                    onPressed: busy
                                        ? null
                                        : () async {
                                            if (await confirm(
                                                    context,
                                                    'Remove item?',
                                                    line.product.name) &&
                                                mounted) {
                                              setState(() =>
                                                  widget.cart.remove(line));
                                              widget.onChanged();
                                            }
                                          },
                                    child: const Text('Remove')),
                              ]),
                              Wrap(
                                  spacing: 6,
                                  children: addOns.entries
                                      .map((a) => FilterChip(
                                          label: Text(
                                              '${a.key} +₱${a.value.toInt()}'),
                                          selected:
                                              line.extras.containsKey(a.key),
                                          onSelected: busy
                                              ? null
                                              : (v) {
                                                  setState(() {
                                                    if (v) {
                                                      line.extras[a.key] =
                                                          a.value;
                                                    } else {
                                                      line.extras.remove(a.key);
                                                    }
                                                  });
                                                  widget.onChanged();
                                                }))
                                      .toList()),
                            ])))),
                const SizedBox(height: 20),
                const Text('02  •  Fulfillment',
                    style:
                        TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                choices(['Pickup', 'Delivery', 'Scheduled delivery'],
                    fulfillment, (v) => setState(() => fulfillment = v)),
                if (delivery) ...[
                  const SizedBox(height: 12),
                  TextField(
                      controller: address,
                      enabled: !busy,
                      maxLines: 2,
                      decoration: const InputDecoration(
                          labelText: 'Complete delivery address',
                          prefixIcon: Icon(Icons.location_on_outlined)))
                ],
                if (scheduled) ...[
                  ListTile(
                      leading: const Icon(Icons.calendar_month),
                      title: Text(date == null
                          ? 'Choose delivery date'
                          : '${date!.month}/${date!.day}/${date!.year}'),
                      onTap: busy ? null : pickDate),
                  ListTile(
                      leading: const Icon(Icons.schedule),
                      title: Text(time == null
                          ? 'Choose delivery time'
                          : time!.format(context)),
                      onTap: busy ? null : pickTime),
                  const Padding(
                      padding: EdgeInsets.all(12),
                      child: Text(
                          'Choose a future delivery slot, up to 90 days ahead. Your preferred schedule is subject to shop confirmation.')),
                ],
                const SizedBox(height: 16),
                const Text('03  •  Payment method',
                    style:
                        TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                choices(
                    ['Cash', 'GCash'],
                    payment,
                    (v) => setState(() {
                          payment = v;
                          if (v == 'Cash') {
                            reference.clear();
                          }
                        })),
                if (payment == 'GCash') ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: reference,
                    enabled: !busy,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'GCash reference number *',
                      hintText: 'Enter transaction reference',
                      prefixIcon: Icon(Icons.receipt_long_outlined),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                      'Enter the reference from your GCash receipt. Payment remains unverified until checked by the shop.'),
                ],
                const SizedBox(height: 12),
                TextField(
                    controller: notes,
                    enabled: !busy,
                    decoration: const InputDecoration(
                        labelText: 'Order notes (optional)')),
                const SizedBox(height: 20),
                Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                        color: yellow.withValues(alpha: .3),
                        borderRadius: BorderRadius.circular(20)),
                    child: Column(children: [
                      amountRow('Subtotal', subtotal),
                      if (delivery) amountRow('Delivery fee', deliveryFee),
                      const Divider(),
                      amountRow('Total', total),
                      amountRow(
                          delivery ? 'Amount due' : '50% down payment', due),
                      const Text(
                          'Demo checkout: payment is not collected or verified.'),
                    ])),
                const SizedBox(height: 16),
              ]),
      ));
}
