import 'package:flutter/material.dart';
import 'dart:ui' show PointerDeviceKind;
import 'package:takoyakiks/theme/app_theme.dart';
import 'package:takoyakiks/models/product.dart';
import 'package:takoyakiks/data/menu.dart';

class MenuPage extends StatefulWidget {
  final void Function(Product) onAdd;
  final String initialCategory;
  final bool scheduled;
  const MenuPage(
      {super.key,
      required this.onAdd,
      this.initialCategory = 'All',
      this.scheduled = false});
  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  late String category = widget.initialCategory;
  String search = '';
  final cats = ['All', 'Takoyaki', '10 Yen Waffle', 'Fried Noodles', 'Siomai'];
  @override
  Widget build(BuildContext context) {
    final filtered = products
        .where((p) =>
            (category == 'All' || p.category == category) &&
            (p.name.toLowerCase().contains(search.toLowerCase())))
        .toList();
    return ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
        children: [
          const Text('Our Menu',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
          const Text('Freshly prepared, made for sharing.'),
          if (widget.scheduled)
            const Card(
                child: ListTile(
                    leading: Icon(Icons.calendar_month, color: red),
                    title: Text('Scheduled order'),
                    subtitle: Text(
                        'Add food, then select your delivery date and time at checkout.'))),
          const SizedBox(height: 14),
          TextField(
              onChanged: (v) => setState(() => search = v),
              decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search food items')),
          const SizedBox(height: 12),
          SizedBox(
              height: 56,
              child: ScrollConfiguration(
                  behavior:
                      ScrollConfiguration.of(context).copyWith(dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                    PointerDeviceKind.trackpad,
                    PointerDeviceKind.stylus
                  }),
                  child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: cats
                          .map((c) => Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                  label: Text(c),
                                  selected: category == c,
                                  selectedColor: yellow,
                                  onSelected: (_) =>
                                      setState(() => category = c))))
                          .toList()))),
          const SizedBox(height: 10),
          LayoutBuilder(builder: (context, constraints) {
            final columns = constraints.maxWidth >= 700
                ? 4
                : constraints.maxWidth >= 300
                    ? 2
                    : 1;
            final width = (constraints.maxWidth - (columns - 1) * 12) / columns;
            return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: filtered
                    .map((p) => SizedBox(
                        width: width,
                        child: Card(
                          color: Colors.white,
                          margin: EdgeInsets.zero,
                          clipBehavior: Clip.antiAlias,
                          child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                        height: 76,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            color:
                                                yellow.withValues(alpha: .25),
                                            borderRadius:
                                                BorderRadius.circular(14)),
                                        child: Center(
                                            child: Text(p.emoji,
                                                style: const TextStyle(
                                                    fontSize: 40)))),
                                    const SizedBox(height: 10),
                                    Text(p.category.toUpperCase(),
                                        style: const TextStyle(
                                            color: red,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold)),
                                    SizedBox(
                                        height: 64,
                                        child: Text(p.name,
                                            maxLines: 3,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold))),
                                    Text(p.detail,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis),
                                    Row(children: [
                                      Expanded(
                                          child: Text(
                                              '₱${p.price.toStringAsFixed(0)}',
                                              style: const TextStyle(
                                                  color: red,
                                                  fontSize: 19,
                                                  fontWeight:
                                                      FontWeight.w900))),
                                      IconButton.filled(
                                          onPressed: () => widget.onAdd(p),
                                          icon: const Icon(Icons.add),
                                          tooltip: 'Add to cart')
                                    ]),
                                  ])),
                        )))
                    .toList());
          }),
          if (filtered.isEmpty)
            const Padding(
                padding: EdgeInsets.all(30),
                child: Text('No matching menu items found.',
                    textAlign: TextAlign.center))
        ]);
  }
}
