import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/catalog_repository.dart';
import '../../../../core/repository/models/catalog_models.dart';

part 'product_details_event.dart';
part 'product_details_state.dart';

class ProductDetailsBloc extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  ProductDetailsBloc(this._catalog, this.productId) : super(const ProductDetailsState()) {
    on<ProductDetailsStarted>(_onStarted);
    on<ProductQuantityChanged>((event, emit) => emit(state.copyWith(quantity: event.quantity.clamp(1, state.product?.stock ?? 1))));
  }

  final CatalogRepository _catalog;
  final String productId;

  Future<void> _onStarted(ProductDetailsStarted event, Emitter<ProductDetailsState> emit) async {
    emit(state.copyWith(status: RequestStatus.loading));
    try {
      emit(state.copyWith(status: RequestStatus.success, product: await _catalog.product(productId)));
    } on ApiException {
      emit(state.copyWith(status: RequestStatus.failed));
    }
  }
}
