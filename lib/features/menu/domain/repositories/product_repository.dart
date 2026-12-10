import '../entities/product.dart';

/// Thrown by repositories when products cannot be loaded.
/// Keeps the presentation layer independent from http/data exceptions.
class ProductFailure implements Exception {
  const ProductFailure([this.message = 'Nu s-au putut încărca produsele']);
  final String message;
  @override
  String toString() => message;
}

/// Contract implemented in the Data layer (Dependency Inversion).
abstract class ProductRepository {
  Future<List<Product>> getProductsByCategory(ProductCategory category);
}
