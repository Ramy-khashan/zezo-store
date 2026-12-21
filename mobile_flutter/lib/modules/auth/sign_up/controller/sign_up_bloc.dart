import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../config/app_controller/app_controller_bloc.dart';
import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc(this._auth, this._app) : super(const SignUpState()) {
    on<SignUpSubmitted>(_onSubmitted);
  }

  final AuthRepository _auth;
  final AppControllerBloc _app;

  Future<void> _onSubmitted(SignUpSubmitted event, Emitter<SignUpState> emit) async {
    emit(const SignUpState(status: RequestStatus.loading));
    try {
      await _auth.register(fullName: event.fullName.trim(), email: event.email.trim(), password: event.password, phone: event.phone.trim());
      emit(const SignUpState(status: RequestStatus.success));
      _app.add(const AppSignedIn());
    } on ApiException catch (e) {
      emit(SignUpState(status: RequestStatus.failed, error: e.message));
    }
  }
}
