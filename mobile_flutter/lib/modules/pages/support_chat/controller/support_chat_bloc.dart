import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_enum.dart';
import '../../../../core/repository/api_exception.dart';
import '../../../../core/repository/auth_repository.dart';
import '../../../../core/repository/models/order_models.dart';
import '../../../../core/repository/support_repository.dart';

part 'support_chat_event.dart';
part 'support_chat_state.dart';

class SupportChatBloc extends Bloc<SupportChatEvent, SupportChatState> {
  SupportChatBloc(this._auth, this._support) : super(const SupportChatState()) {
    on<SupportChatStarted>(_onStarted);
    on<SupportMessageReceived>((event, emit) => emit(state.copyWith(messages: [...state.messages, event.message])));
    on<SupportConnectionChanged>((event, emit) => emit(state.copyWith(connected: event.connected)));
    on<SupportMessageSent>((event, emit) {
      final text = event.text.trim();
      if (text.isNotEmpty) _support.send(text);
    });
  }

  final AuthRepository _auth;
  final SupportRepository _support;
  final _subs = <StreamSubscription<dynamic>>[];

  Future<void> _onStarted(SupportChatStarted event, Emitter<SupportChatState> emit) async {
    emit(state.copyWith(status: RequestStatus.loading));
    try {
      final me = await _auth.me();
      final history = await _support.history(me.id);
      emit(state.copyWith(status: RequestStatus.success, myId: me.id, messages: history));
      for (final s in _subs) {
        await s.cancel();
      }
      _subs
        ..clear()
        ..add(_support.messages.listen((m) => add(SupportMessageReceived(m))))
        ..add(_support.connected.listen((c) => add(SupportConnectionChanged(c))));
      _support.connect();
    } on ApiException {
      emit(state.copyWith(status: RequestStatus.failed));
    }
  }

  @override
  Future<void> close() async {
    for (final s in _subs) {
      await s.cancel();
    }
    _support.disconnect();
    return super.close();
  }
}
