/// Base URL of the coffee-shop REST API. Replace with your real backend.
///
/// Expected contract:
///   GET {baseUrl}/products?category=hot_coffee
///   -> 200 [ {"id": 1, "name": "Latte", "category": "hot_coffee",
///             "price": 4.5, "rating": 4.8, "image_url": "https://..."} ]
class ApiConfig {
  /// true: in-app fake backend (see mock_api_client.dart). false: real server.
  static const useMockApi = true;
  static const baseUrl = 'https://example.com/api';
  static const timeout = Duration(seconds: 10);
}
