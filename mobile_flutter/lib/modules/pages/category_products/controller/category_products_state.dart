part of 'category_products_bloc.dart';

class CategoryProductsState extends Equatable {
  const CategoryProductsState({required this.selectedId, this.status = RequestStatus.loading, this.categories = const [], this.products = const []});

  final String selectedId;
  final RequestStatus status;
  final List<Category> categories;
  final List<Product> products;

  Category? get selected => categories.where((c) => c.id == selectedId).firstOrNull;

  CategoryProductsState copyWith({String? selectedId, RequestStatus? status, List<Category>? categories, List<Product>? products}) =>
      CategoryProductsState(
        selectedId: selectedId ?? this.selectedId,
        status: status ?? this.status,
        categories: categories ?? this.categories,
        products: products ?? this.products,
      );

  @override
  List<Object?> get props => [selectedId, status, categories, products];
}
