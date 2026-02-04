import 'package:tsday_test_task/domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({required super.code, required super.name, required super.imageUrl, required super.stock});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      code: json['code'],
      name: json['name'],
      imageUrl: json['image_url'],
      stock: Map<String, int>.from(json['stock']),
    );
  }
}
