part of 'shop_bloc.dart';

class ShopState extends Equatable {
  const ShopState({this.status = RequestStatus.loading, this.categories = const []});
  final RequestStatus status;
  final List<Category> categories;

  @override
  List<Object?> get props => [status, categories];
}
