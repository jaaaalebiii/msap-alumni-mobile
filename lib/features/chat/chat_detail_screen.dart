import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../models/chat.dart';
import '../../theme/colors.dart';
import '../../theme/spacing.dart';
import '../../utils/date_formatters.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/empty_state.dart';
import '../../widgets/loading_widget.dart';

class ChatDetailScreen extends ConsumerStatefulWidget {
  const ChatDetailScreen({super.key, required this.chatId});

  final String chatId;

  @override
  ConsumerState<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends ConsumerState<ChatDetailScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<Message> _messages = [];
  String? _loadedChatId;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatsAsync = ref.watch(chatsProvider);

    return Scaffold(
      appBar: const CustomAppBar(title: 'Messages', leading: BackButton()),
      body: chatsAsync.when(
        data: (chats) {
          final chat = chats.where((item) => item.id == widget.chatId).firstOrNull;
          if (chat == null) {
            return const EmptyState(
              title: 'Chat not found',
              message: 'This conversation is not available.',
            );
          }

          if (_loadedChatId != chat.id) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) {
                return;
              }
              setState(() {
                _loadedChatId = chat.id;
                _messages
                  ..clear()
                  ..addAll(chat.messages);
              });
            });
          }

          return Column(
            children: [
              _ChatHeader(chat: chat),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final message = _messages[index];
                    return _MessageBubble(message: message);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '${chat.memberName} is typing...',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.muted,
                          fontStyle: FontStyle.italic,
                        ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              _Composer(
                controller: _messageController,
                onSend: () {
                  final text = _messageController.text.trim();
                  if (text.isEmpty) {
                    return;
                  }
                  setState(() {
                    _messages.add(
                      Message(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        senderName: 'You',
                        text: text,
                        isMe: true,
                        timestamp: DateTime.now(),
                        type: MessageType.text,
                      ),
                    );
                    _messageController.clear();
                  });
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (_scrollController.hasClients) {
                      _scrollController.animateTo(
                        _scrollController.position.maxScrollExtent + 120,
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOut,
                      );
                    }
                  });
                },
              ),
            ],
          );
        },
        loading: () => const LoadingWidget(message: 'Loading conversation...'),
        error: (context, error) => const EmptyState(
          title: 'Conversation unavailable',
          message: 'Could not load chat details.',
        ),
      ),
    );
  }
}

class _ChatHeader extends StatelessWidget {
  const _ChatHeader({required this.chat});

  final Chat chat;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.md, AppSpacing.md, 0),
      child: ListTile(
        leading: CircleAvatar(
          radius: 26,
          backgroundImage: AssetImage(chat.memberPhoto),
        ),
        title: Text(
          chat.memberName,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(chat.isOnline ? 'Online' : 'Last seen ${formatDateTime(chat.timestamp)}'),
        trailing: Icon(
          chat.isOnline ? Icons.fiber_manual_record_rounded : Icons.circle_outlined,
          color: chat.isOnline ? AppColors.success : AppColors.muted,
          size: 14,
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final alignment = message.isMe ? Alignment.centerRight : Alignment.centerLeft;
    final bubbleColor = message.isMe ? AppColors.primary : AppColors.surface;
    final textColor = message.isMe ? Colors.white : AppColors.text;

    return Align(
      alignment: alignment,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 320),
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: bubbleColor,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment:
              message.isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            if (message.type == MessageType.image) ...[
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.image_rounded, size: 42, color: textColor),
                      const SizedBox(height: 8),
                      Text(
                        message.image ?? 'Image placeholder',
                        style: TextStyle(color: textColor),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            Text(
              message.text,
              style: TextStyle(color: textColor, height: 1.4),
            ),
            const SizedBox(height: 6),
            Text(
              formatDateTime(message.timestamp),
              style: TextStyle(
                color: message.isMe ? Colors.white.withValues(alpha: 0.84) : AppColors.muted,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.onSend,
  });

  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.md),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                minLines: 1,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: 'Type a message',
                  prefixIcon: Icon(Icons.emoji_emotions_outlined),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            FloatingActionButton(
              onPressed: onSend,
              elevation: 0,
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.send_rounded, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

extension _FirstOrNullExtension<E> on Iterable<E> {
  E? get firstOrNull => isEmpty ? null : first;
}
