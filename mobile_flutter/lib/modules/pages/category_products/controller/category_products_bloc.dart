import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/catalog_repository.dart';
import '../../../../core/repository/models/catalog_models.dart';

part 'category_products_event.dart';
part 'category_products_state.dart';

class CategoryProductsBloc extends Bloc<CategoryProductsEvent, CategoryProductsState> {
  CategoryProductsBloc(this._catalog, String categoryId) : super(CategoryProductsState(selectedId: categoryId)) {
    on<CategoryProductsStarted>(_onStarted);
    on<CategorySelected>(_onSelected);
  }

  final CatalogRepository _catalog;

  Future<void> _onStarted(CategoryProductsStarted event, Emitter<CategoryProductsState> emit) async {
    try {
      final (categories, products) = await (_catalog.categories(), _catalog.products(categoryId: state.selectedId, limit: 100)).wait;
      emit(state.copyWith(status: RequestStatus.success, categories: categories, products: products));
    } on ParallelWaitError<dynamic, dynamic> {
      emit(state.copyWith(status: RequestStatus.failed));
    }
  }

  Future<void> _onSelected(CategorySelected event, Emitter<CategoryProductsState> emit) async {
    emit(state.copyWith(selectedId: event.categoryId, status: RequestStatus.loading));
    try {
      final products = await _catalog.products(categoryId: event.categoryId, limit: 100);
      if (state.selectedId == event.categoryId) emit(state.copyWith(status: RequestStatus.success, products: products));
    } on ApiException {
      emit(state.copyWith(status: RequestStatus.failed));
    }
  }
}
