part of 'app_controller_bloc.dart';

sealed class AppControllerEvent extends Equatable {
  const AppControllerEvent();
  @override
  List<Object?> get props => [];
}

final class AppSignedIn extends AppControllerEvent {
  const AppSignedIn();
}

final class AppSignedOut extends AppControllerEvent {
  const AppSignedOut();
}

final class AppThemeModeChanged extends AppControllerEvent {
  const AppThemeModeChanged(this.mode);
  final ThemeMode mode;
  @override
  List<Object?> get props => [mode];
}
