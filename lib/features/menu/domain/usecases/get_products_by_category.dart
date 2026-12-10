import '../entities/product.dart';
import '../repositories/product_repository.dart';

/// One business action: "give me the products of a category".
class GetProductsByCategory {
  const GetProductsByCategory(this._repository);
  final ProductRepository _repository;

  Future<List<Product>> call(ProductCategory category) =>
      _repository.getProductsByCategory(category);
}
