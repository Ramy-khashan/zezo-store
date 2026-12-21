import 'package:flutter_bloc/flutter_bloc.dart';

/// Favorite product ids. TODO: persist locally or sync with the API.
class FavoritesCubit extends Cubit<Set<String>> {
  FavoritesCubit() : super(const {});

  void toggle(String id) => emit(state.contains(id) ? ({...state}..remove(id)) : {...state, id});
}
