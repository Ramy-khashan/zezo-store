import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/components/content_frame.dart';
import '../../../../core/components/empty_hint.dart';
import '../../../../core/components/glass.dart';
import '../../../../core/components/request_view.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/funcations/translation.dart';
import '../../../../core/repository/models/order_models.dart';
import '../controller/support_chat_bloc.dart';

class SupportChatScreen extends StatefulWidget {
  const SupportChatScreen({super.key});

  @override
  State<SupportChatScreen> createState() => _SupportChatScreenState();
}

class _SupportChatScreenState extends State<SupportChatScreen> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _send() {
    context.read<SupportChatBloc>().add(SupportMessageSent(_text.text));
    _text.clear();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return BlocBuilder<SupportChatBloc, SupportChatState>(builder: (context, state) {
      final reversed = state.messages.reversed.toList();
      return Scaffold(
        appBar: AppBar(
          title: Column(children: [
            Text(AppStrings.supportTitle.trans),
            Text(
              (state.connected ? AppStrings.onlineStatus : AppStrings.connecting).trans,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: state.connected ? p.success : p.muted),
            ),
          ]),
        ),
        body: RequestView(
          status: state.status,
          onRetry: () => context.read<SupportChatBloc>().add(const SupportChatStarted()),
          child: ContentFrame(
            maxWidth: 760,
            child: Column(children: [
              Expanded(
                child: state.messages.isEmpty
                    ? EmptyHint(icon: AppIcons.chat, title: AppStrings.helpTitle.trans, body: AppStrings.helpBody.trans)
                    : ListView.builder(
                        reverse: true,
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        itemCount: reversed.length,
                        itemBuilder: (_, i) => _Bubble(message: reversed[i], mine: reversed[i].senderId == state.myId),
                      ),
              ),
              Glass(
                border: false,
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                    child: Row(children: [
                      Expanded(
                        child: TextField(
                          controller: _text,
                          minLines: 1,
                          maxLines: 4,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _send(),
                          decoration: InputDecoration(
                            hintText: AppStrings.writeMessage.trans,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide(color: p.border)),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide(color: p.border)),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide(color: p.text)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      IconButton.filled(
                        tooltip: AppStrings.send.trans,
                        style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
                        icon: const Icon(AppIcons.send, size: 20),
                        onPressed: state.connected ? _send : null,
                      ),
                    ]),
                  ),
                ),
              ),
            ]),
          ),
        ),
      );
    });
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message, required this.mine});
  final ChatMessage message;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final scheme = Theme.of(context).colorScheme;
    final time = message.createdAt?.toLocal();
    return Align(
      alignment: mine ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: FractionallySizedBox(
          widthFactor: null,
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
            decoration: BoxDecoration(
              color: mine ? scheme.primary : p.sand,
              borderRadius: BorderRadiusDirectional.only(
                topStart: const Radius.circular(18),
                topEnd: const Radius.circular(18),
                bottomStart: Radius.circular(mine ? 18 : 4),
                bottomEnd: Radius.circular(mine ? 4 : 18),
              ),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(message.text, style: TextStyle(color: mine ? scheme.onPrimary : p.text, height: 1.45)),
              if (time != null)
                Text(DateFormat.Hm().format(time), style: TextStyle(fontSize: 11, color: (mine ? scheme.onPrimary : p.muted).withValues(alpha: .75))),
            ]),
          ),
        ),
      ),
    );
  }
}
