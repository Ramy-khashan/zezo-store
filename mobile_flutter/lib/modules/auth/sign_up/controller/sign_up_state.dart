part of 'sign_up_bloc.dart';

class SignUpState extends Equatable {
  const SignUpState({this.status = RequestStatus.init, this.error = ''});
  final RequestStatus status;
  final String error;

  @override
  List<Object?> get props => [status, error];
}
