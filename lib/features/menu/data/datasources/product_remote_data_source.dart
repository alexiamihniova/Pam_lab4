import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../../core/network/api_config.dart';
import '../../domain/entities/product.dart';
import '../models/product_model.dart';

/// Low-level HTTP error, translated to a domain failure by the repository.
class ServerException implements Exception {
  const ServerException(this.message);
  final String message;
}

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts(ProductCategory category);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl(this._client);
  final http.Client _client;

  @override
  Future<List<ProductModel>> fetchProducts(ProductCategory category) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}/products')
        .replace(queryParameters: {'category': category.apiValue});

    // 1. HTTP GET (async: the UI stays responsive while we wait).
    final response = await _client.get(uri).timeout(ApiConfig.timeout);

    if (response.statusCode != 200) {
      throw ServerException('HTTP ${response.statusCode}');
    }

    // 2. Raw body (String) -> decoded JSON (List<dynamic>).
    final decoded = jsonDecode(utf8.decode(response.bodyBytes)) as List;

    // 3. Each JSON object -> ProductModel via fromJson.
    return decoded
        .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
