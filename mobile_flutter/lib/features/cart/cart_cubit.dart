import 'package:flutter_bloc/flutter_bloc.dart';

import '../catalog/data/models.dart';

class CartLine {
  CartLine(this.product, this.quantity);
  final Product product;
  final int quantity;
  double get total => product.finalPrice * quantity;
}

class CartCubit extends Cubit<List<CartLine>> {
  CartCubit() : super(const []);

  void add(Product p) {
    final i = state.indexWhere((l) => l.product.id == p.id);
    if (i == -1) {
      emit([...state, CartLine(p, 1)]);
    } else {
      setQuantity(p.id, state[i].quantity + 1);
    }
  }

  void setQuantity(String productId, int quantity) {
    emit([
      for (final l in state)
        if (l.product.id != productId) l else if (quantity > 0) CartLine(l.product, quantity),
    ]);
  }

  void clear() => emit(const []);

  double get subtotal => state.fold(0, (sum, l) => sum + l.total);
}
