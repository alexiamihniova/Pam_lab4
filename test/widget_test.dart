import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab4/features/menu/domain/entities/product.dart';
import 'package:lab4/features/menu/domain/repositories/product_repository.dart';
import 'package:lab4/features/menu/domain/usecases/get_products_by_category.dart';
import 'package:lab4/features/menu/presentation/cubit/menu_cubit.dart';
import 'package:lab4/features/menu/presentation/pages/menu_screen.dart';

class _FakeRepo implements ProductRepository {
  _FakeRepo({this.fail = false});
  bool fail;

  @override
  Future<List<Product>> getProductsByCategory(ProductCategory c) async {
    if (fail) throw const ProductFailure();
    return [
      Product(
          id: 1,
          name: 'Latte',
          category: c,
          price: 4.5,
          rating: 4.8,
          imageUrl: ''),
    ];
  }
}

Widget _app(_FakeRepo repo) => MaterialApp(
      home: BlocProvider(
        create: (_) => MenuCubit(GetProductsByCategory(repo)),
        child: const MenuScreen(),
      ),
    );

void main() {
  testWidgets('shows products on success', (tester) async {
    await tester.pumpWidget(_app(_FakeRepo()));
    await tester.pumpAndSettle();
    expect(find.text('Latte'), findsOneWidget);
    expect(find.text('\$4.50'), findsOneWidget);
  });

  testWidgets('shows error and retries', (tester) async {
    final repo = _FakeRepo(fail: true);
    await tester.pumpWidget(_app(repo));
    await tester.pumpAndSettle();
    expect(find.text('Nu s-au putut încărca produsele'), findsOneWidget);

    repo.fail = false;
    await tester.tap(find.text('Reîncearcă'));
    await tester.pumpAndSettle();
    expect(find.text('Latte'), findsOneWidget);
  });
}
