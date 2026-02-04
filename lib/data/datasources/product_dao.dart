class ProductDao {
  final List<Map<String, dynamic>> _mockDb = [
    {
      'code': '4601234567890',
      'name': 'Кроссовки беговые',
      'image_url': 'https://ir.ozone.ru/s3/multimedia-a/6717819178.jpg',
      'stock': {'41': 5, '42': 0, '43': 2},
    },
    {
      'code': '4609876543210',
      'name': 'Худи Oversize',
      'image_url': 'https://cdn1.ozone.ru/s3/multimedia-1-0/c600/7054172460.jpg',
      'stock': {'S': 12, 'M': 8, 'L': 1},
    },
    {
      'code': '4605554443332',
      'name': 'Рюкзак',
      'image_url': 'https://avatars.mds.yandex.net/i?id=397887dde7ca8f60b49f0cfc379afad45dca6605-12445046-images-thumbs&n=13',
      'stock': {'Universal': 15},
    },
  ];

  int _pointer = 0;

  Future<Map<String, dynamic>> fetchProductData(String? code) async {
    await Future.delayed(const Duration(milliseconds: 800));

    if (code != null && code.isNotEmpty) {
      return _mockDb.firstWhere((item) => item['code'] == code, orElse: () => throw Exception('Product not found'));
    } else {
      final data = _mockDb[_pointer % _mockDb.length];
      _pointer++;
      return data;
    }
  }
}
