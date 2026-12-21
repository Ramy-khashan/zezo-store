import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';

part 'sign_in_event.dart';
part 'sign_in_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc(this._auth, this._app) : super(const SignInState()) {
    on<SignInSubmitted>(_onSubmitted);
  }

  final AuthRepository _auth;
  final AppControllerBloc _app;

  Future<void> _onSubmitted(SignInSubmitted event, Emitter<SignInState> emit) async {
    emit(const SignInState(status: RequestStatus.loading));
    try {
      await _auth.login(event.email.trim(), event.password);
      emit(const SignInState(status: RequestStatus.success));
      _app.add(const AppSignedIn());
    } on ApiException catch (e) {
      emit(SignInState(status: RequestStatus.failed, error: e.message));
    }
  }
}
