import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';
import '../../../../core/repository/models/order_models.dart';
import '../../../../core/repository/orders_repository.dart';

part 'checkout_event.dart';
part 'checkout_state.dart';

class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  CheckoutBloc(this._orders, this._auth) : super(const CheckoutState()) {
    on<CheckoutStarted>(_onStarted);
    on<CheckoutSubmitted>(_onSubmitted);
  }

  final OrdersRepository _orders;
  final AuthRepository _auth;

  /// Prefills name and phone from the profile.
  Future<void> _onStarted(CheckoutStarted event, Emitter<CheckoutState> emit) async {
    try {
      emit(state.copyWith(profile: await _auth.me()));
    } on ApiException {
      // The form still works without a prefill.
    }
  }

  Future<void> _onSubmitted(CheckoutSubmitted event, Emitter<CheckoutState> emit) async {
    emit(state.copyWith(status: RequestStatus.loading, error: ''));
    try {
      final id = await _orders.placeOrder(items: event.items, shippingFee: event.shippingFee, address: event.address, notes: event.notes);
      emit(state.copyWith(status: RequestStatus.success, orderId: id));
    } on ApiException catch (e) {
      emit(state.copyWith(status: RequestStatus.failed, error: e.message));
    }
  }
}
