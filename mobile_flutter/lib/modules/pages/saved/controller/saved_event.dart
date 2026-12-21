part of 'saved_bloc.dart';

sealed class SavedEvent extends Equatable {
  const SavedEvent();
  @override
  List<Object?> get props => [];
}

final class SavedIdsChanged extends SavedEvent {
  const SavedIdsChanged(this.ids);
  final List<String> ids;
  @override
  List<Object?> get props => [ids];
}
