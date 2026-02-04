
import 'package:tsday_test_task/domain/entities/product.dart';

abstract interface class ProductRepository {
  Future<Product> getProductByCode(String? code);
}