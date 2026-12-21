import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_enum.dart';
import '../../core/constants/storage_key.dart';
import '../../core/funcations/preference_utils.dart';
import '../../core/repository/auth_repository.dart';

part 'app_controller_event.dart';
part 'app_controller_state.dart';

/// App-wide state the router and theme listen to: sign-in status and theme mode.
class AppControllerBloc extends Bloc<AppControllerEvent, AppControllerState> {
  AppControllerBloc(this._auth, this._prefs)
      : super(AppControllerState(
          authStatus: _auth.isSignedIn ? AuthStatus.authenticated : AuthStatus.unauthenticated,
          themeMode: ThemeMode.values.asNameMap()[_prefs.getString(StorageKeys.themeMode)] ?? ThemeMode.system,
        )) {
    on<AppSignedIn>((event, emit) => emit(state.copyWith(authStatus: AuthStatus.authenticated)));
    on<AppSignedOut>(_onSignedOut);
    on<AppThemeModeChanged>(_onThemeMode);
  }

  final AuthRepository _auth;
  final PreferenceUtils _prefs;

  Future<void> _onSignedOut(AppSignedOut event, Emitter<AppControllerState> emit) async {
    await _auth.logout();
    emit(state.copyWith(authStatus: AuthStatus.unauthenticated));
  }

  Future<void> _onThemeMode(AppThemeModeChanged event, Emitter<AppControllerState> emit) async {
    emit(state.copyWith(themeMode: event.mode));
    await _prefs.setString(StorageKeys.themeMode, event.mode.name);
  }
}
