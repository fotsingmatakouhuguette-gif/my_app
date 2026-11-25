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
      MyItem(title: 'Brioche', subtitle: 'Soft homemade bread'),
      MyItem(title: 'Banana', subtitle: 'Yellow and sweet fruit'),
      MyItem(title: 'Tomato', subtitle: 'Red and juicy vegetable'),
    ];

    return MaterialApp(
      title: 'My List App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Items'),
        ),
        body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text(item.title),
                subtitle: Text(item.subtitle),
              ),
            );
          },
        ),
      ),
    );
  }
}