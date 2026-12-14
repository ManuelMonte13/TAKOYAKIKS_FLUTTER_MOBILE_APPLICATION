import 'package:flutter/material.dart';
import 'package:takoyakiks/theme/app_theme.dart';
import 'package:takoyakiks/widgets/dialogs.dart';
import 'package:takoyakiks/models/product.dart';
import 'package:takoyakiks/models/cart_line.dart';
import 'package:takoyakiks/models/order_record.dart';
import 'package:takoyakiks/services/order_store.dart';
import 'package:takoyakiks/screens/home_page.dart';
import 'package:takoyakiks/screens/menu_page.dart';
import 'package:takoyakiks/screens/cart_page.dart';
import 'package:takoyakiks/screens/history_page.dart';
import 'package:takoyakiks/screens/settings_page.dart';

class ShopShell extends StatefulWidget {
  final String name, email;
  final Future<void> Function() onLogout;
  const ShopShell(
      {super.key,
      required this.name,
      required this.email,
      required this.onLogout});
  @override
  State<ShopShell> createState() => _ShopShellState();
}

class _ShopShellState extends State<ShopShell> {
  int tab = 0;
  final cart = <CartLine>[];
  final history = <OrderRecord>[];
  int get count => cart.fold(0, (a, b) => a + b.qty);
  double get subtotal => cart.fold<double>(0, (a, b) => a + b.total);
  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  OrderStore get store => OrderStore(widget.email);
  bool loading = true;
  Future<void> _loadHistory() async {
    try {
      final saved = await store.load();
      if (mounted) {
        setState(() {
          history.addAll(saved);
          loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        await notice(context, 'Unable to load orders',
            'Restart the app to retry. Checkout is disabled to protect saved orders.',
            error: true);
      }
    }
  }

  Future<void> _saveOrder(OrderRecord o) async {
    if (loading) throw StateError('Order history unavailable');
    await store.save([o, ...history]);
    if (mounted) {
      setState(() {
        history.insert(0, o);
        cart.clear();
        tab = 2;
      });
    }
  }

  bool schedule = false;
  String category = 'All';
  int menuRevision = 0;
  Future<void> add(Product p) async {
    final i = cart.indexWhere((x) => x.product.name == p.name);
    if (i >= 0 && cart[i].qty >= 99) {
      await notice(context, 'Quantity limit', 'Maximum 99 per item.',
          error: true);
      return;
    }
    setState(() {
      if (i < 0) {
        cart.add(CartLine(p, 1));
      } else {
        cart[i].qty++;
      }
    });
    await notice(context, 'Added to cart', '${p.name} added to your order.');
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
          name: widget.name,
          onBrowse: () => setState(() {
                category = 'All';
                menuRevision++;
                tab = 1;
              }),
          onCategory: (value) => setState(() {
                category = value;
                menuRevision++;
                tab = 1;
              }),
          onReserve: () => setState(() {
                schedule = true;
                category = 'All';
                menuRevision++;
                tab = 1;
              })),
      MenuPage(
          key: ValueKey(menuRevision),
          onAdd: add,
          initialCategory: category,
          scheduled: schedule),
      HistoryPage(history: history),
      SettingsPage(
          name: widget.name, email: widget.email, onLogout: widget.onLogout)
    ];
    return Scaffold(
        body: SafeArea(child: IndexedStack(index: tab, children: pages)),
        floatingActionButton: tab == 3
            ? null
            : FloatingActionButton.extended(
                backgroundColor: red,
                foregroundColor: Colors.white,
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => CartPage(
                            cart: cart,
                            scheduledInitially: schedule,
                            onChanged: () => setState(() {}),
                            onComplete: (o) async {
                              await _saveOrder(o);
                              if (mounted) setState(() => schedule = false);
                            }))),
                icon: const Icon(Icons.shopping_bag_outlined),
                label: Text(
                    '${schedule ? 'Schedule' : 'Cart'} ($count) • ₱${subtotal.toStringAsFixed(0)}')),
        bottomNavigationBar: NavigationBar(
            selectedIndex: tab,
            onDestinationSelected: (i) => setState(() => tab = i),
            destinations: const [
              NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home'),
              NavigationDestination(
                  icon: Icon(Icons.restaurant_menu), label: 'Menu'),
              NavigationDestination(
                  icon: Icon(Icons.receipt_long), label: 'Orders'),
              NavigationDestination(
                  icon: Icon(Icons.settings_outlined), label: 'Settings')
            ]));
  }
}
