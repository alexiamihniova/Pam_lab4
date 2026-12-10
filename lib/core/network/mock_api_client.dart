import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// Fake backend so the app runs without a server.
///
/// It is a real `http.Client`: the data source still builds a GET request,
/// awaits a response and parses a JSON body, exactly as with a real API.
/// To use a real server set `ApiConfig.useMockApi = false` and `baseUrl`.
http.Client createMockApiClient() => MockClient((request) async {
  await Future<void>.delayed(const Duration(milliseconds: 800));
  final category = request.url.queryParameters['category'];
  final items = _products.where((p) => p['category'] == category).toList();
  return http.Response(
    jsonEncode(items),
    200,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );
});

String _img(String id) =>
    'https://images.unsplash.com/photo-$id?auto=format&fit=crop&w=500&q=70';

final _products = <Map<String, Object>>[
  {
    'id': 1,
    'name': 'Latte',
    'category': 'hot_coffee',
    'price': 4.5,
    'rating': 4.8,
    'image_url': _img('1561882468-9110e03e0f78'),
  },
  {
    'id': 2,
    'name': 'Caramel Latte',
    'category': 'hot_coffee',
    'price': 4.9,
    'rating': 4.7,
    'image_url': _img('1599398054066-846f28917f38'),
  },
  {
    'id': 3,
    'name': 'Cappuccino',
    'category': 'hot_coffee',
    'price': 4.2,
    'rating': 4.6,
    'image_url': _img('1557006021-b85faa2bc5e2'),
  },
  {
    'id': 4,
    'name': 'Americano',
    'category': 'hot_coffee',
    'price': 3.5,
    'rating': 4.4,
    'image_url': _img('1532004491497-ba35c367d634'),
  },
  {
    'id': 5,
    'name': 'Espresso',
    'category': 'hot_coffee',
    'price': 2.8,
    'rating': 4.5,
    'image_url': _img('1579992357154-faf4bde95b3d'),
  },
  {
    'id': 6,
    'name': 'Macchiato',
    'category': 'hot_coffee',
    'price': 3.9,
    'rating': 4.3,
    'image_url': _img('1557772611-722dabe20327'),
  },
  {
    'id': 7,
    'name': 'Mocha',
    'category': 'hot_coffee',
    'price': 4.8,
    'rating': 4.9,
    'image_url': _img('1607260550778-aa9d29444ce1'),
  },
  {
    'id': 8,
    'name': 'Hot Chocolate',
    'category': 'hot_coffee',
    'price': 4.0,
    'rating': 4.6,
    'image_url': _img('1542990253-0d0f5be5f0ed'),
  },
  {
    'id': 9,
    'name': 'Iced Latte',
    'category': 'iced_coffee',
    'price': 4.7,
    'rating': 4.6,
    'image_url': _img('1461023058943-07fcbe16d735'),
  },
  {
    'id': 10,
    'name': 'Cold Brew',
    'category': 'iced_coffee',
    'price': 4.5,
    'rating': 4.8,
    'image_url': _img('1517701604599-bb29b565090c'),
  },
  {
    'id': 11,
    'name': 'Iced Americano',
    'category': 'iced_coffee',
    'price': 3.8,
    'rating': 4.3,
    'image_url': _img('1571934811356-5cc061b6821f'),
  },
  {
    'id': 12,
    'name': 'Iced Mocha',
    'category': 'iced_coffee',
    'price': 5.0,
    'rating': 4.7,
    'image_url': _img('1497515114629-f71d768fd07c'),
  },
  {
    'id': 13,
    'name': 'Strawberry Frappuccino',
    'category': 'frappuccino',
    'price': 5.5,
    'rating': 4.9,
    'image_url': _img('1572490122747-3968b75cc699'),
  },
  {
    'id': 14,
    'name': 'Caramel Frappuccino',
    'category': 'frappuccino',
    'price': 5.2,
    'rating': 4.7,
    'image_url': _img('1553909489-cd47e0907980'),
  },
  {
    'id': 15,
    'name': 'Mocha Frappuccino',
    'category': 'frappuccino',
    'price': 5.3,
    'rating': 4.6,
    'image_url': _img('1558961363-fa8fdf82db35'),
  },
  {
    'id': 16,
    'name': 'Chocolate Cake',
    'category': 'desserts',
    'price': 5.9,
    'rating': 4.9,
    'image_url': _img('1578985545062-69928b1d9587'),
  },
  {
    'id': 17,
    'name': 'Brownie',
    'category': 'desserts',
    'price': 3.9,
    'rating': 4.7,
    'image_url': _img('1606313564200-e75d5e30476c'),
  },
  {
    'id': 18,
    'name': 'Cheesecake',
    'category': 'desserts',
    'price': 5.5,
    'rating': 4.8,
    'image_url': _img('1533134242443-d4fd215305ad'),
  },
  {
    'id': 19,
    'name': 'Croissant',
    'category': 'desserts',
    'price': 3.2,
    'rating': 4.5,
    'image_url': _img('1555507036-ab1f4038808a'),
  },
  {
    'id': 20,
    'name': 'Green Tea',
    'category': 'tea',
    'price': 3.0,
    'rating': 4.4,
    'image_url': _img('1556679343-c7306c1976bc'),
  },
  {
    'id': 21,
    'name': 'Black Tea',
    'category': 'tea',
    'price': 2.9,
    'rating': 4.3,
    'image_url': _img('1544787219-7f47ccb76574'),
  },
  {
    'id': 22,
    'name': 'Matcha Latte',
    'category': 'tea',
    'price': 4.6,
    'rating': 4.7,
    'image_url': _img('1564890369478-c89ca6d9cde9'),
  },
  {
    'id': 23,
    'name': 'Herbal Tea',
    'category': 'tea',
    'price': 3.1,
    'rating': 4.2,
    'image_url': _img('1576092768241-dec231879fc3'),
  },
];
