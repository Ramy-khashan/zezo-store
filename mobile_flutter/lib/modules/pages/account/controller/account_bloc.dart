import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';
import '../../../../core/repository/models/order_models.dart';

part 'account_event.dart';
part 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  AccountBloc(this._auth) : super(const AccountState()) {
    on<AccountStarted>(_load);
  }

  final AuthRepository _auth;

  Future<void> _load(AccountStarted event, Emitter<AccountState> emit) async {
    try {
      emit(AccountState(status: RequestStatus.success, profile: await _auth.me()));
    } on ApiException {
      emit(const AccountState(status: RequestStatus.failed));
    }
  }
}
