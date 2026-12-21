import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/models/order_models.dart';
import '../../../../core/repository/orders_repository.dart';

part 'orders_event.dart';
part 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc(this._orders) : super(const OrdersState()) {
    on<OrdersStarted>((event, emit) => _load(emit, showLoading: true));
    on<OrdersRefreshed>((event, emit) => _load(emit));
  }

  final OrdersRepository _orders;

  Future<void> _load(Emitter<OrdersState> emit, {bool showLoading = false}) async {
    if (showLoading) emit(const OrdersState());
    try {
      emit(OrdersState(status: RequestStatus.success, orders: await _orders.myOrders()));
    } on ApiException {
      emit(const OrdersState(status: RequestStatus.failed));
    }
  }
}
