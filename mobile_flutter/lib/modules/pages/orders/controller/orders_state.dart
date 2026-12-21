part of 'orders_bloc.dart';

class OrdersState extends Equatable {
  const OrdersState({this.status = RequestStatus.loading, this.orders = const []});
  final RequestStatus status;
  final List<Order> orders;

  @override
  List<Object?> get props => [status, orders];
}
