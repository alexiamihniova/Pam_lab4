import '../../domain/entities/product.dart';

sealed class MenuState {
  const MenuState({required this.category});
  final ProductCategory category;
}

class MenuLoading extends MenuState {
  const MenuLoading({required super.category});
}

class MenuSuccess extends MenuState {
  const MenuSuccess({
    required super.category,
    required this.products,
    this.query = '',
  });

  /// All products of [category] as returned by the API.
  final List<Product> products;
  final String query;

  /// Products matching the search text (client-side filter).
  List<Product> get visibleProducts {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return products;
    return products.where((p) => p.name.toLowerCase().contains(q)).toList();
  }

  MenuSuccess copyWith({String? query}) => MenuSuccess(
    category: category,
    products: products,
    query: query ?? this.query,
  );
}

class MenuError extends MenuState {
  const MenuError({required super.category, required this.message});
  final String message;
}
