part of 'support_chat_bloc.dart';

sealed class SupportChatEvent extends Equatable {
  const SupportChatEvent();
  @override
  List<Object?> get props => [];
}

final class SupportChatStarted extends SupportChatEvent {
  const SupportChatStarted();
}

final class SupportMessageReceived extends SupportChatEvent {
  const SupportMessageReceived(this.message);
  final ChatMessage message;
  @override
  List<Object?> get props => [message];
}

final class SupportConnectionChanged extends SupportChatEvent {
  const SupportConnectionChanged(this.connected);
  final bool connected;
  @override
  List<Object?> get props => [connected];
}

final class SupportMessageSent extends SupportChatEvent {
  const SupportMessageSent(this.text);
  final String text;
  @override
  List<Object?> get props => [text];
}
