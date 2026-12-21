part of 'product_details_bloc.dart';

class ProductDetailsState extends Equatable {
  const ProductDetailsState({this.status = RequestStatus.loading, this.product, this.quantity = 1});
  final RequestStatus status;
  final Product? product;
  final int quantity;

  ProductDetailsState copyWith({RequestStatus? status, Product? product, int? quantity}) =>
      ProductDetailsState(status: status ?? this.status, product: product ?? this.product, quantity: quantity ?? this.quantity);

  @override
  List<Object?> get props => [status, product, quantity];
}
