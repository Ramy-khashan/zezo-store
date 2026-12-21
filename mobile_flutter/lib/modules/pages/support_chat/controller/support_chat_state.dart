part of 'support_chat_bloc.dart';

class SupportChatState extends Equatable {
  const SupportChatState({this.status = RequestStatus.loading, this.myId = '', this.messages = const [], this.connected = false});
  final RequestStatus status;
  final String myId;
  final List<ChatMessage> messages;
  final bool connected;

  SupportChatState copyWith({RequestStatus? status, String? myId, List<ChatMessage>? messages, bool? connected}) => SupportChatState(
        status: status ?? this.status,
        myId: myId ?? this.myId,
        messages: messages ?? this.messages,
        connected: connected ?? this.connected,
      );

  @override
  List<Object?> get props => [status, myId, messages, connected];
}
