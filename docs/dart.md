# Lab 2 — Steps 1 to 4 (Dart)

## Step 1: `price` function
```dart
double price({required double unit, required int quantity, double discount = 0}) {
  return (unit * quantity) - discount;
}

void main() {
  print('Call 1 (default discount): ${price(unit: 500, quantity: 2)}');
  print('Call 2: ${price(unit: 500, quantity: 2, discount: 100)}');
  print('Call 3: ${price(unit: 1200, quantity: 3, discount: 200)}');
}
```

## Step 2: `findTown` with nullable return and `??`
```dart
String? findTown(String code) {
  const towns = {
    'YDE': 'Yaounde',
    'DLA': 'Douala',
    'LIM': 'Limbe',
  };
  return towns[code];
}

void main() {
  print('Known code: ${findTown('YDE') ?? 'Unknown town'}');
  print('Unknown code: ${findTown('ABC') ?? 'Unknown town'}');
}
```

## Step 3: `where`, `map`, and `fold` on a list of five prices
```dart
void main() {
  final prices = <double>[250, 600, 450, 1500, 800];

  final above500 = prices.where((p) => p > 500).toList();
  print('Prices above 500: $above500');

  final increasedBy10 = prices.map((p) => p * 1.10).toList();
  print('Increased by 10%: $increasedBy10');

  final total = prices.fold<double>(0, (sum, p) => sum + p);
  print('Total: $total');
}
```

## Step 4: `Product` class (`const`, getter, `describe()`) and `async` function
```dart
class Product {
  final String name;
  final double amount;

  const Product({required this.name, required this.amount});

  String get formattedAmount => '\$${amount.toStringAsFixed(2)}';

  String describe() {
    return '$name costs$formattedAmount';
  }
}

Future<String> fetchMessage() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Loaded message after 1 second';
}

Future<void> main() async {
  const item = Product(name: 'Backpack', amount: 29.99);
  print(item.describe());

  final text = await fetchMessage();
  print(text);
}
```