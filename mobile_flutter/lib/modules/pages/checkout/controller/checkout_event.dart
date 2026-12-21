part of 'checkout_bloc.dart';

sealed class CheckoutEvent extends Equatable {
  const CheckoutEvent();
  @override
  List<Object?> get props => [];
}

final class CheckoutStarted extends CheckoutEvent {
  const CheckoutStarted();
}

final class CheckoutSubmitted extends CheckoutEvent {
  const CheckoutSubmitted({required this.items, required this.shippingFee, required this.address, this.notes});
  final List<OrderItem> items;
  final double shippingFee;
  final Map<String, dynamic> address;
  final String? notes;
  @override
  List<Object?> get props => [items, shippingFee, address, notes];
}
