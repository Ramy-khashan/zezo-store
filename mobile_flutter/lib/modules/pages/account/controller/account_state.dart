part of 'account_bloc.dart';

class AccountState extends Equatable {
  const AccountState({this.status = RequestStatus.loading, this.profile});
  final RequestStatus status;
  final UserProfile? profile;

  @override
  List<Object?> get props => [status, profile];
}
