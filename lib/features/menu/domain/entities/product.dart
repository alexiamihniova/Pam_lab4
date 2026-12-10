/// Pure Dart business objects: no JSON, no Flutter, no HTTP.
enum ProductCategory {
  hotCoffee('hot_coffee', 'Hot Coffee'),
  icedCoffee('iced_coffee', 'Iced Coffee'),
  frappuccino('frappuccino', 'Frappuccino'),
  desserts('desserts', 'Desserts'),
  tea('tea', 'Tea');

  const ProductCategory(this.apiValue, this.label);

  /// Value used by the API (query param / JSON field).
  final String apiValue;
  final String label;

  static ProductCategory? fromApiValue(String? value) {
    for (final c in values) {
      if (c.apiValue == value) return c;
    }
    return null;
  }
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.imageUrl,
  });

  final int id;
  final String name;
  final ProductCategory category;
  final double price;
  final double rating;
  final String imageUrl;
}
