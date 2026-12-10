import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/usecases/get_products_by_category.dart';
import 'menu_state.dart';

/// Calls the use case and turns its result into UI states.
class MenuCubit extends Cubit<MenuState> {
  MenuCubit(this._getProducts)
    : super(const MenuLoading(category: ProductCategory.hotCoffee));

  final GetProductsByCategory _getProducts;

  Future<void> loadCategory(ProductCategory category) async {
    emit(MenuLoading(category: category)); // UI shows the spinner
    try {
      final products = await _getProducts(category);
      // Ignore stale responses if the user switched category meanwhile.
      if (state.category != category) return;
      emit(MenuSuccess(category: category, products: products));
    } on ProductFailure catch (e) {
      if (state.category != category) return;
      emit(MenuError(category: category, message: e.message));
    }
  }

  void retry() => loadCategory(state.category);

  void search(String query) {
    final s = state;
    if (s is MenuSuccess) emit(s.copyWith(query: query));
  }
}
