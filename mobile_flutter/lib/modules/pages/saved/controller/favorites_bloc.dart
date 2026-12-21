import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/funcations/preference_utils.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

/// Saved product ids, newest first, kept on the device.
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc(this._prefs)
      : super(FavoritesState(ids: _prefs.getString(_key).split(',').where((e) => e.isNotEmpty).toList())) {
    on<FavoriteToggled>(_onToggled);
  }

  static const _key = 'favorite_ids';
  final PreferenceUtils _prefs;

  Future<void> _onToggled(FavoriteToggled event, Emitter<FavoritesState> emit) async {
    final ids = state.ids.contains(event.productId) ? (List.of(state.ids)..remove(event.productId)) : [event.productId, ...state.ids];
    emit(FavoritesState(ids: ids));
    await _prefs.setString(_key, ids.join(','));
  }
}
