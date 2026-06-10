import '../data/products_data.dart';
import '../models/product.dart';

class ProductApiService {
  Future<List<Product>> fetchProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List<Product>.from(productsData);
  }
}
