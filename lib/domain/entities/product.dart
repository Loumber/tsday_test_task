class Product {
  final String code;
  final String name;
  final String imageUrl;
  final Map<String, int> stock;

  Product({required this.code, required this.name, required this.imageUrl, required this.stock});

  List<String> get formattedStock => stock.entries
      .map((e) => 'Размер ${e.key}: ${e.value} шт.')
      .toList();
}

