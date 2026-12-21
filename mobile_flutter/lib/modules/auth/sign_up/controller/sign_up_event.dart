part of 'sign_up_bloc.dart';

sealed class SignUpEvent extends Equatable {
  const SignUpEvent();
  @override
  List<Object?> get props => [];
}

final class SignUpSubmitted extends SignUpEvent {
  const SignUpSubmitted({required this.fullName, required this.email, required this.password, this.phone = ''});
  final String fullName;
  final String email;
  final String password;
  final String phone;
  @override
  List<Object?> get props => [fullName, email, password, phone];
}
