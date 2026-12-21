part of 'category_products_bloc.dart';

sealed class CategoryProductsEvent extends Equatable {
  const CategoryProductsEvent();
  @override
  List<Object?> get props => [];
}

final class CategoryProductsStarted extends CategoryProductsEvent {
  const CategoryProductsStarted();
}

final class CategorySelected extends CategoryProductsEvent {
  const CategorySelected(this.categoryId);
  final String categoryId;
  @override
  List<Object?> get props => [categoryId];
}
