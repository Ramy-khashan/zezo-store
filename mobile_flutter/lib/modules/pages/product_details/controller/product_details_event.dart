part of 'product_details_bloc.dart';

sealed class ProductDetailsEvent extends Equatable {
  const ProductDetailsEvent();
  @override
  List<Object?> get props => [];
}

final class ProductDetailsStarted extends ProductDetailsEvent {
  const ProductDetailsStarted();
}

final class ProductQuantityChanged extends ProductDetailsEvent {
  const ProductQuantityChanged(this.quantity);
  final int quantity;
  @override
  List<Object?> get props => [quantity];
}
