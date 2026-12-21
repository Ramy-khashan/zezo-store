import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/catalog_repository.dart';
import '../../../../core/repository/models/catalog_models.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._catalog) : super(const HomeState()) {
    on<HomeStarted>((event, emit) => _load(emit));
    on<HomeRefreshed>((event, emit) => _load(emit));
  }

  final CatalogRepository _catalog;

  Future<void> _load(Emitter<HomeState> emit) async {
    try {
      final (banners, categories, featured, latest) = await (
        _catalog.banners(),
        _catalog.categories(),
        _catalog.products(featured: true, limit: 10),
        _catalog.products(limit: 20),
      ).wait;
      emit(HomeState(status: RequestStatus.success, banners: banners, categories: categories, featured: featured, latest: latest));
    } on ParallelWaitError<dynamic, dynamic> {
      emit(state.copyWith(status: RequestStatus.failed));
    } on ApiException {
      emit(state.copyWith(status: RequestStatus.failed));
    }
  }
}
