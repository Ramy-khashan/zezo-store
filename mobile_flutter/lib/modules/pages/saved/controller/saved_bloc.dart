import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/catalog_repository.dart';
import '../../../../core/repository/models/catalog_models.dart';

part 'saved_event.dart';
part 'saved_state.dart';

/// Products for the saved ids. Fetches only ids it hasn't loaded yet.
class SavedBloc extends Bloc<SavedEvent, SavedState> {
  SavedBloc(this._catalog) : super(const SavedState()) {
    on<SavedIdsChanged>(_onIds);
  }

  final CatalogRepository _catalog;
  final _cache = <String, Product>{};

  Future<void> _onIds(SavedIdsChanged event, Emitter<SavedState> emit) async {
    List<Product> ordered() => [for (final id in event.ids) if (_cache[id] != null) _cache[id]!];
    final missing = event.ids.where((id) => !_cache.containsKey(id)).toList();
    if (missing.isEmpty) return emit(SavedState(status: RequestStatus.success, products: ordered()));
    emit(SavedState(status: RequestStatus.loading, products: ordered()));
    try {
      for (final p in await _catalog.productsByIds(missing)) {
        _cache[p.id] = p;
      }
      emit(SavedState(status: RequestStatus.success, products: ordered()));
    } on ApiException {
      emit(SavedState(status: RequestStatus.failed, products: ordered()));
    }
  }
}
