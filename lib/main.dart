import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyItem {
  final String title;
  final String subtitle;

  const MyItem({required this.title, required this.subtitle});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      MyItem(
        title: 'Very Long Item Title That Exceeds Available Horizontal Space Inside A Row Without Expanded',
        subtitle: 'Item 1',
      ),
      MyItem(
        title: 'Second Long Item Title Designed Specifically To Trigger A Row Overflow Error In Flutter',
        subtitle: 'Item 2',
      ),
      MyItem(
        title: 'Third Long Item Title That Will Also Overflow Until Wrapped With An Expanded Widget',
        subtitle: 'Item 3',
      ),
    ];

    return MaterialApp(
      title: 'Overflow Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Task 7 — Overflow Fix'),
        ),
        body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    CircleAvatar(child: Text('${index + 1}')),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(item.title),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}