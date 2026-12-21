import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/catalog_repository.dart';
import '../../../../core/repository/models/catalog_models.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc(this._catalog) : super(const SearchState()) {
    on<SearchQueryChanged>(_onQuery);
  }

  final CatalogRepository _catalog;
  int _seq = 0;

  /// Debounced: only the latest query after a 350 ms pause hits the API.
  Future<void> _onQuery(SearchQueryChanged event, Emitter<SearchState> emit) async {
    final q = event.query.trim();
    final my = ++_seq;
    if (q.isEmpty) return emit(const SearchState());
    emit(SearchState(query: q, status: RequestStatus.loading, results: state.results));
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (my != _seq) return;
    try {
      final results = await _catalog.products(search: q, limit: 50);
      if (my == _seq) emit(SearchState(query: q, status: RequestStatus.success, results: results));
    } on ApiException {
      if (my == _seq) emit(SearchState(query: q, status: RequestStatus.failed));
    }
  }
}
