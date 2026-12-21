part of 'favorites_bloc.dart';

class FavoritesState extends Equatable {
  const FavoritesState({this.ids = const []});
  final List<String> ids;

  @override
  List<Object?> get props => [ids];
}
