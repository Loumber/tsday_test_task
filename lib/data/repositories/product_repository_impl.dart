import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_dao.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductDao _dao;

  ProductRepositoryImpl(this._dao);

  @override
  Future<Product> getProductByCode(String? code) async {
    try {
      final Map<String, dynamic> rawData = await _dao.fetchProductData(code);
      return ProductModel.fromJson(rawData);
    } catch (e) {
      rethrow;
    }
  }
}