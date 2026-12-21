import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/catalog_repository.dart';
import '../../../../core/repository/models/catalog_models.dart';

part 'shop_event.dart';
part 'shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  ShopBloc(this._catalog) : super(const ShopState()) {
    on<ShopStarted>(_load);
  }

  final CatalogRepository _catalog;

  Future<void> _load(ShopStarted event, Emitter<ShopState> emit) async {
    emit(const ShopState());
    try {
      emit(ShopState(status: RequestStatus.success, categories: await _catalog.categories()));
    } on ApiException {
      emit(const ShopState(status: RequestStatus.failed));
    }
  }
}
