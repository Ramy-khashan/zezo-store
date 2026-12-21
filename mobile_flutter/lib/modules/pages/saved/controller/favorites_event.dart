part of 'favorites_bloc.dart';

sealed class FavoritesEvent extends Equatable {
  const FavoritesEvent();
  @override
  List<Object?> get props => [];
}

final class FavoriteToggled extends FavoritesEvent {
  const FavoriteToggled(this.productId);
  final String productId;
  @override
  List<Object?> get props => [productId];
}
