part of 'checkout_bloc.dart';

class CheckoutState extends Equatable {
  const CheckoutState({this.status = RequestStatus.init, this.profile, this.orderId, this.error = ''});
  final RequestStatus status;
  final UserProfile? profile;
  final String? orderId;
  final String error;

  CheckoutState copyWith({RequestStatus? status, UserProfile? profile, String? orderId, String? error}) => CheckoutState(
        status: status ?? this.status,
        profile: profile ?? this.profile,
        orderId: orderId ?? this.orderId,
        error: error ?? this.error,
      );

  @override
  List<Object?> get props => [status, profile, orderId, error];
}
