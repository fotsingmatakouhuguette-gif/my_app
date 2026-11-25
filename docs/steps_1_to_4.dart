double price({required double unit, required int quantity, double discount = 0}) {
  return unit * quantity - discount;
}

String? findTown(String code) {
  const towns = {
    'YDE': 'Yaounde',
    'DLA': 'Douala',
    'BUE': 'Buea',
  };
  return towns[code];
}

class Product {
  final String title;
  final double cost;

  const Product(this.title, this.cost);

  String get formattedCost => '${cost.toStringAsFixed(0)} XAF';

  String describe() => '$title - $formattedCost';
}

Future<String> loadNote() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Done after 1 second';
}

Future<void> main() async {
  print(price(unit: 1200, quantity: 2));
  print(price(unit: 1200, quantity: 2, discount: 300));
  print(price(unit: 850, quantity: 4, discount: 150));

  print(findTown('YDE') ?? 'Unknown town');
  print(findTown('KRI') ?? 'Unknown town');

  final prices = [300.0, 750.0, 420.0, 1400.0, 950.0];
  final over500 = prices.where((p) => p > 500).toList();
  final plusTenPercent = prices.map((p) => p * 1.1).toList();
  final total = prices.fold(0.0, (acc, p) => acc + p);

  print('Over 500: $over500');
  print('Plus 10%: $plusTenPercent');
  print('Total: $total');

  const item = Product('Sketchbook', 2500);
  print(item.describe());

  final note = await loadNote();
  print(note);
}