import '../../domain/entities/product.dart';

/// Data-layer representation of a product: knows about JSON.
/// Extends the entity so the repository can return it as a [Product].
class ProductModel extends Product {
  const ProductModel({
    required super.id,
    required super.name,
    required super.category,
    required super.price,
    required super.rating,
    required super.imageUrl,
  });

  /// Deserialization: Map (decoded JSON) -> ProductModel.
  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: (json['id'] as num).toInt(),
    name: json['name'] as String,
    category:
        ProductCategory.fromApiValue(json['category'] as String?) ??
        ProductCategory.hotCoffee,
    price: (json['price'] as num).toDouble(),
    rating: (json['rating'] as num?)?.toDouble() ?? 0,
    imageUrl: (json['image_url'] as String?) ?? '',
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category.apiValue,
    'price': price,
    'rating': rating,
    'image_url': imageUrl,
  };
}
