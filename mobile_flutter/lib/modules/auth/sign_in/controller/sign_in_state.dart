part of 'sign_in_bloc.dart';

class SignInState extends Equatable {
  const SignInState({this.status = RequestStatus.init, this.error = ''});
  final RequestStatus status;
  final String error;

  @override
  List<Object?> get props => [status, error];
}
