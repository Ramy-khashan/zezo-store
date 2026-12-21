part of 'saved_bloc.dart';

class SavedState extends Equatable {
  const SavedState({this.status = RequestStatus.init, this.products = const []});
  final RequestStatus status;
  final List<Product> products;

  @override
  List<Object?> get props => [status, products];
}
