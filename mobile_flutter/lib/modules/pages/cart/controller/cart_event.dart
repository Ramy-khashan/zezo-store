part of 'cart_bloc.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object?> get props => [];
}

final class CartItemAdded extends CartEvent {
  const CartItemAdded(this.product, [this.quantity = 1]);
  final Product product;
  final int quantity;
  @override
  List<Object?> get props => [product, quantity];
}

/// Quantity 0 removes the line.
final class CartQuantityChanged extends CartEvent {
  const CartQuantityChanged(this.productId, this.quantity);
  final String productId;
  final int quantity;
  @override
  List<Object?> get props => [productId, quantity];
}

final class CartCleared extends CartEvent {
  const CartCleared();
}
