import 'package:flutter_test/flutter_test.dart';
import 'package:zezo_store/core/funcations/responsive.dart';
import 'package:zezo_store/core/repository/models/catalog_models.dart';
import 'package:zezo_store/modules/pages/cart/controller/cart_bloc.dart';

const _watch = Product(id: 'w', nameEn: 'Watch', nameAr: 'ساعة', price: 2000, salePrice: 1500, stock: 5);
const _tee = Product(id: 't', nameEn: 'Tee', nameAr: 'قميص', price: 450, stock: 50);

Future<void> _settle() => Future<void>.delayed(Duration.zero);

void main() {
  group('CartBloc', () {
    test('adds lines, merges the same product and uses the sale price', () async {
      final bloc = CartBloc()
        ..add(const CartItemAdded(_watch))
        ..add(const CartItemAdded(_tee, 2));
      await _settle();
      bloc.add(const CartItemAdded(_watch));
      await _settle();
      await _settle();

      expect(bloc.state.lines.length, 2);
      expect(bloc.state.count, 4);
      expect(bloc.state.subtotal, 1500 * 2 + 450 * 2);
      await bloc.close();
    });

    test('charges delivery below 3,000 EGP and is free from 3,000', () async {
      final bloc = CartBloc()..add(const CartItemAdded(_tee));
      await _settle();
      expect(bloc.state.shipping, 60);
      expect(bloc.state.total, 510);

      bloc.add(const CartItemAdded(_watch, 2));
      await _settle();
      expect(bloc.state.subtotal, 3450);
      expect(bloc.state.shipping, 0);
      await bloc.close();
    });

    test('quantity 0 removes the line', () async {
      final bloc = CartBloc()..add(const CartItemAdded(_tee));
      await _settle();
      bloc.add(const CartQuantityChanged('t', 0));
      await _settle();
      expect(bloc.state.isEmpty, isTrue);
      expect(bloc.state.shipping, 0);
      await bloc.close();
    });
  });

  test('product grid columns grow with width', () {
    expect(ResponsiveUtils.productColumns(375), 2);
    expect(ResponsiveUtils.productColumns(700), 3);
    expect(ResponsiveUtils.productColumns(900), 4);
    expect(ResponsiveUtils.productColumns(1280), 5);
  });
}
