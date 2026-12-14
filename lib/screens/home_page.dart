import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HomePage extends StatelessWidget {
  final String name;
  final VoidCallback onBrowse, onReserve;
  final ValueChanged<String> onCategory;
  const HomePage(
      {super.key,
      required this.name,
      required this.onBrowse,
      required this.onReserve,
      required this.onCategory});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
        children: [
          Row(children: [
            Image.asset('assets/takoyakiks_logo.png', width: 108, height: 66),
            const Spacer(),
            const Icon(Icons.location_on_outlined, color: red),
            const Text('Sikatuna',
                style: TextStyle(fontWeight: FontWeight.w600))
          ]),
          const SizedBox(height: 24),
          Text('Hello, $name!',
              style:
                  const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
          const Text('What are you craving today?'),
          const SizedBox(height: 20),
          Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                  gradient:
                      const LinearGradient(colors: [red, Color(0xFF86130F)]),
                  borderRadius: BorderRadius.circular(26)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('JAPANESE STREET FOOD',
                        style: TextStyle(
                            color: yellow,
                            fontSize: 11,
                            letterSpacing: 1.4,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    const Text('Big flavor.\nHappy cravings.',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 29,
                            height: 1.2,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    const Text('Fresh bites for every occasion.',
                        style: TextStyle(color: Colors.white)),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                        style: FilledButton.styleFrom(
                            backgroundColor: yellow, foregroundColor: dark),
                        onPressed: onBrowse,
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Explore menu')),
                  ])),
          const SizedBox(height: 26),
          Row(children: [
            const Expanded(
                child: Text('Explore categories',
                    style:
                        TextStyle(fontSize: 18, fontWeight: FontWeight.w700))),
            TextButton(onPressed: onBrowse, child: const Text('View all'))
          ]),
          const SizedBox(height: 8),
          Wrap(spacing: 10, runSpacing: 10, children: [
            for (final entry in const {
              'Takoyaki': '🐙',
              '10 Yen Waffle': '🧇',
              'Fried Noodles': '🍜',
              'Siomai': '🥟'
            }.entries)
              ActionChip(
                  avatar: Text(entry.value),
                  label: Text(entry.key),
                  onPressed: () => onCategory(entry.key),
                  backgroundColor: Colors.white)
          ]),
          const SizedBox(height: 24),
          Card(
              color: Colors.white,
              elevation: 0,
              child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.calendar_month_outlined,
                            color: red, size: 32),
                        const SizedBox(height: 10),
                        const Text('Planning ahead?',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w700)),
                        const Text(
                            'Reserve your food order for delivery on your preferred date and time.'),
                        const SizedBox(height: 14),
                        OutlinedButton.icon(
                            onPressed: onReserve,
                            icon: const Icon(Icons.schedule),
                            label: const Text('Schedule an order')),
                      ]))),
        ],
      );
}
