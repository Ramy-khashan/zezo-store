part of 'app_controller_bloc.dart';

class AppControllerState extends Equatable {
  const AppControllerState({this.authStatus = AuthStatus.unauthenticated, this.themeMode = ThemeMode.system});

  final AuthStatus authStatus;
  final ThemeMode themeMode;

  AppControllerState copyWith({AuthStatus? authStatus, ThemeMode? themeMode}) =>
      AppControllerState(authStatus: authStatus ?? this.authStatus, themeMode: themeMode ?? this.themeMode);

  @override
  List<Object?> get props => [authStatus, themeMode];
}
