import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

import 'core/network/api_config.dart';
import 'core/network/mock_api_client.dart';
import 'core/theme/app_theme.dart';
import 'features/menu/data/datasources/product_remote_data_source.dart';
import 'features/menu/data/repositories/product_repository_impl.dart';
import 'features/menu/domain/usecases/get_products_by_category.dart';
import 'features/menu/presentation/cubit/menu_cubit.dart';
import 'features/menu/presentation/pages/menu_screen.dart';

void main() => runApp(const CoffeeApp());

class CoffeeApp extends StatelessWidget {
  const CoffeeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Manual dependency injection: Data -> Domain -> Presentation.
    final dataSource = ProductRemoteDataSourceImpl(
      ApiConfig.useMockApi ? createMockApiClient() : http.Client(),
    );
    final repository = ProductRepositoryImpl(dataSource);
    final useCase = GetProductsByCategory(repository);

    return MaterialApp(
      title: 'Coffee Shop',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: BlocProvider(
        create: (_) => MenuCubit(useCase),
        child: const MenuScreen(),
      ),
    );
  }
}
