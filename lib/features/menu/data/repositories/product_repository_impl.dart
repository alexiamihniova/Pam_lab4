import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';

/// Implements the Domain contract using the remote data source.
/// Translates any low-level error (network, timeout, bad JSON, bad status)
/// into a [ProductFailure] so upper layers never see http/json details.
class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._remote);
  final ProductRemoteDataSource _remote;

  @override
  Future<List<Product>> getProductsByCategory(ProductCategory category) async {
    try {
      return await _remote.fetchProducts(category);
    } catch (_) {
      throw const ProductFailure();
    }
  }
}
