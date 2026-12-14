import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/order_record.dart';

class OrderStore {
  final String email;
  const OrderStore(this.email);
  String get key => 'orders:${email.trim().toLowerCase()}';
  Future<List<OrderRecord>> load() async {
    final p = await SharedPreferences.getInstance();
    return (p.getStringList(key) ?? [])
        .map((s) => OrderRecord.fromJson(jsonDecode(s)))
        .toList();
  }

  Future<void> save(List<OrderRecord> orders) async {
    final p = await SharedPreferences.getInstance();
    if (!await p.setStringList(
        key, orders.map((o) => jsonEncode(o.toJson())).toList())) {
      throw StateError('Unable to save orders');
    }
  }
}
