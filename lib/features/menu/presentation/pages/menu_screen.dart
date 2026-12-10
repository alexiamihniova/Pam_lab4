import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/product.dart';
import '../cubit/menu_cubit.dart';
import '../cubit/menu_state.dart';
import '../widgets/category_chip.dart';
import '../widgets/product_card.dart';
import '../widgets/search_bar_field.dart';

/// DATA FLOW (top to bottom, then back up):
///
/// 1. UI: user taps a [CategoryChip] -> `MenuCubit.loadCategory(category)`.
/// 2. Cubit emits [MenuLoading] (spinner) and calls the use case
///    `GetProductsByCategory` (Domain).
/// 3. The use case asks `ProductRepository` (abstract, Domain); the real
///    implementation is `ProductRepositoryImpl` (Data).
/// 4. The repository calls `ProductRemoteDataSource`, which does
///    `await http.get(.../products?category=...)`.
/// 5. The JSON body is decoded (`jsonDecode`) and each item is deserialized
///    with `ProductModel.fromJson`; models are `Product`s (the entity).
/// 6. On any error the repository throws `ProductFailure`, otherwise returns
///    the list back up: data source -> repository -> use case -> cubit.
/// 7. The cubit emits [MenuSuccess] or [MenuError]; `BlocBuilder` rebuilds
///    this screen: grid of [ProductCard]s, or message + "Reîncearcă" button.
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<MenuCubit>().loadCategory(ProductCategory.hotCoffee);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _addToCart(Product product) {
    // Cart is out of scope: give feedback only.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('${product.name} added to cart')));
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<MenuCubit>();
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: _Header(),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
              child: SearchBarField(
                controller: _searchController,
                onChanged: cubit.search,
              ),
            ),
            BlocBuilder<MenuCubit, MenuState>(
              buildWhen: (a, b) => a.category != b.category,
              builder: (context, state) => SizedBox(
                height: 46,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: ProductCategory.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final c = ProductCategory.values[i];
                    return CategoryChip(
                      label: c.label,
                      icon: c.icon,
                      selected: c == state.category,
                      onTap: () {
                        _searchController.clear();
                        cubit.loadCategory(c);
                      },
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<MenuCubit, MenuState>(
                builder: (context, state) => AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: KeyedSubtree(
                    key: ValueKey(
                      '${state.runtimeType}-${state.category.name}',
                    ),
                    child: switch (state) {
                      MenuLoading() => const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.accent,
                        ),
                      ),
                      MenuError(:final message) => _ErrorView(
                        message: message,
                        onRetry: cubit.retry,
                      ),
                      MenuSuccess() => _ProductGrid(
                        products: state.visibleProducts,
                        onAdd: _addToCart,
                      ),
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning ☕',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
              SizedBox(height: 4),
              Text(
                'What would you\nlike to drink?',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 26,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Icon(
            Icons.shopping_bag_outlined,
            color: AppColors.accent,
          ),
        ),
      ],
    );
  }
}

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.products, required this.onAdd});
  final List<Product> products;
  final ValueChanged<Product> onAdd;

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Center(
        child: Text(
          'Niciun produs găsit',
          style: TextStyle(color: AppColors.textSecondary),
        ),
      );
    }
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.72,
      ),
      itemCount: products.length,
      itemBuilder: (_, i) => TweenAnimationBuilder<double>(
        // Staggered fade + slide-up entrance.
        tween: Tween(begin: 0, end: 1),
        duration: Duration(milliseconds: 350 + (i % 6) * 70),
        curve: Curves.easeOutCubic,
        builder: (_, t, child) => Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - t)),
            child: child,
          ),
        ),
        child: ProductCard(
          product: products[i],
          onAdd: () => onAdd(products[i]),
        ),
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 48,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Reîncearcă'),
            ),
          ],
        ),
      ),
    );
  }
}

/// UI-only icon mapping (kept out of the Domain layer on purpose).
extension ProductCategoryIcon on ProductCategory {
  IconData get icon => switch (this) {
    ProductCategory.hotCoffee => Icons.coffee,
    ProductCategory.icedCoffee => Icons.local_drink,
    ProductCategory.frappuccino => Icons.icecream,
    ProductCategory.desserts => Icons.cake,
    ProductCategory.tea => Icons.emoji_food_beverage,
  };
}
