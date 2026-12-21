import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_constant.dart';
import '../../../../core/repository/models/catalog_models.dart';
import '../../../../core/repository/models/order_models.dart';

part 'cart_event.dart';
part 'cart_state.dart';

/// The bag. Lives for the signed-in session (provided by the shell route).
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<CartItemAdded>(_onAdded);
    on<CartQuantityChanged>(_onQuantity);
    on<CartCleared>((event, emit) => emit(const CartState()));
  }

  void _onAdded(CartItemAdded event, Emitter<CartState> emit) {
    final i = state.lines.indexWhere((l) => l.product.id == event.product.id);
    if (i == -1) {
      emit(CartState(lines: [...state.lines, CartLine(event.product, event.quantity)]));
    } else {
      add(CartQuantityChanged(event.product.id, state.lines[i].quantity + event.quantity));
    }
  }

  void _onQuantity(CartQuantityChanged event, Emitter<CartState> emit) {
    emit(CartState(lines: [
      for (final l in state.lines)
        if (l.product.id != event.productId) l else if (event.quantity > 0) CartLine(l.product, event.quantity),
    ]));
  }
}
