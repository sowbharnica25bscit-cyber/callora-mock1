import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/callora_components.dart';
import 'messaging_models.dart';

/// Private and group community messaging screen with read receipts, image
/// attachments, timestamps, safety policy banner, and moderation controls.
class MessagingScreen extends StatefulWidget {
  const MessagingScreen({super.key, this.initialThreads});

  final List<ChatThread>? initialThreads;

  @override
  State<MessagingScreen> createState() => _MessagingScreenState();
}

class _MessagingScreenState extends State<MessagingScreen> {
  final _messageController = TextEditingController();
  late List<ChatThread> _threads;
  ChatThreadType? _filterType;
  late String _activeThreadId;
  bool _attachImage = false;

  @override
  void initState() {
    super.initState();
    _threads = List.of(widget.initialThreads ?? buildDefaultChatThreads());
    _activeThreadId = _threads.first.id;
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  ChatThread get _activeThread =>
      _threads.firstWhere((t) => t.id == _activeThreadId);

  List<ChatThread> get _visibleThreads => _filterType == null
      ? _threads
      : _threads.where((t) => t.type == _filterType).toList();

  String _formatTime(DateTime time) {
    final hh = time.hour.toString().padLeft(2, '0');
    final mm = time.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty && !_attachImage) return;

    final message = ChatMessage(
      id: 'm-${DateTime.now().millisecondsSinceEpoch}',
      senderName: 'You',
      text: text.isEmpty ? 'Shared an image' : text,
      sentAt: DateTime.now(),
      isMine: true,
      imageLabel: _attachImage ? 'Attached Community Photo' : null,
    );

    setState(() {
      _threads = _threads.map((t) {
        if (t.id != _activeThreadId) return t;
        return t.copyWith(messages: [...t.messages, message]);
      }).toList();
      _messageController.clear();
      _attachImage = false;
    });
  }

  void _flagMessage(String messageId) {
    setState(() {
      _threads = _threads.map((t) {
        if (t.id != _activeThreadId) return t;
        return t.copyWith(
          messages: t.messages
              .map(
                (m) => m.id == messageId
                    ? m.copyWith(isFlagged: true)
                    : m,
              )
              .toList(),
        );
      }).toList();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Message flagged for moderation')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final active = _activeThread;

    return Scaffold(
      appBar: AppBar(title: const Text('Community Messaging')),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            color: AppColors.primary.withValues(alpha: 0.1),
            child: const Row(
              children: [
                Icon(Icons.shield_outlined, size: 16, color: AppColors.primary),
                SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    'Safety policy: keep updates respectful and verified.',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: _filterType == null,
                  onSelected: (_) => setState(() => _filterType = null),
                ),
                const SizedBox(width: AppSpacing.xs),
                ChoiceChip(
                  label: const Text('Group'),
                  selected: _filterType == ChatThreadType.group,
                  onSelected: (_) =>
                      setState(() => _filterType = ChatThreadType.group),
                ),
                const SizedBox(width: AppSpacing.xs),
                ChoiceChip(
                  label: const Text('Private'),
                  selected: _filterType == ChatThreadType.private,
                  onSelected: (_) =>
                      setState(() => _filterType = ChatThreadType.private),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Row(
              children: _visibleThreads.map((thread) {
                final isSelected = thread.id == _activeThreadId;
                return Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xs),
                  child: ActionChip(
                    label: Text('${thread.title} (${thread.type.label})'),
                    backgroundColor: isSelected
                        ? AppColors.primary.withValues(alpha: 0.16)
                        : null,
                    onPressed: () =>
                        setState(() => _activeThreadId = thread.id),
                  ),
                );
              }).toList(),
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              padding: AppSpacing.screenPadding,
              itemCount: active.messages.length,
              itemBuilder: (context, index) {
                final msg = active.messages[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: Align(
                    alignment: msg.isMine
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 320),
                      child: CalloraCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    msg.senderName,
                                    style: textTheme.labelSmall,
                                  ),
                                ),
                                if (!msg.isMine && !msg.isFlagged)
                                  IconButton(
                                    tooltip: 'Flag message',
                                    icon: const Icon(
                                      Icons.flag_outlined,
                                      size: 16,
                                    ),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    onPressed: () => _flagMessage(msg.id),
                                  ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              msg.isRemovedByModerator
                                  ? 'Removed by moderator'
                                  : msg.text,
                              style: textTheme.bodyLarge,
                            ),
                            if (msg.imageLabel != null) ...[
                              const SizedBox(height: AppSpacing.xs),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.image_outlined,
                                    size: 16,
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(width: AppSpacing.xxs),
                                  Text(
                                    msg.imageLabel!,
                                    style: textTheme.labelSmall,
                                  ),
                                ],
                              ),
                            ],
                            const SizedBox(height: AppSpacing.xxs),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _formatTime(msg.sentAt),
                                  style: textTheme.labelSmall,
                                ),
                                if (msg.isMine) ...[
                                  const SizedBox(width: AppSpacing.xxs),
                                  Icon(
                                    msg.isRead ? Icons.done_all : Icons.done,
                                    size: 14,
                                    color: msg.isRead
                                        ? AppColors.primary
                                        : AppColors.lightTextSecondary,
                                  ),
                                ],
                                if (msg.isFlagged) ...[
                                  const SizedBox(width: AppSpacing.xs),
                                  const Text(
                                    'Flagged',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: AppColors.warning,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Attach image',
                    icon: Icon(
                      _attachImage ? Icons.image : Icons.image_outlined,
                      color: _attachImage ? AppColors.primary : null,
                    ),
                    onPressed: () =>
                        setState(() => _attachImage = !_attachImage),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: InputDecoration(
                        hintText: _attachImage
                            ? 'Add caption for image...'
                            : 'Write a message...',
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  IconButton.filled(
                    tooltip: 'Send message',
                    icon: const Icon(Icons.send),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
