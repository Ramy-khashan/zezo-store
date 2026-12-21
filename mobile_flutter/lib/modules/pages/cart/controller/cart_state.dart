part of 'cart_bloc.dart';

class CartLine extends Equatable {
  const CartLine(this.product, this.quantity);
  final Product product;
  final int quantity;

  double get total => product.finalPrice * quantity;

  OrderItem toOrderItem() => OrderItem(
        productId: product.id,
        quantity: quantity,
        unitPrice: product.finalPrice,
        nameEn: product.nameEn,
        nameAr: product.nameAr,
        image: product.cover,
      );

  @override
  List<Object?> get props => [product, quantity];
}

class CartState extends Equatable {
  const CartState({this.lines = const []});
  final List<CartLine> lines;

  bool get isEmpty => lines.isEmpty;
  int get count => lines.fold(0, (s, l) => s + l.quantity);
  double get subtotal => lines.fold(0, (s, l) => s + l.total);
  double get shipping => isEmpty || subtotal >= AppConstants.freeShippingFrom ? 0 : AppConstants.shippingFlat;
  double get total => subtotal + shipping;
  double get untilFreeShipping => (AppConstants.freeShippingFrom - subtotal).clamp(0, AppConstants.freeShippingFrom);

  @override
  List<Object?> get props => [lines];
}
