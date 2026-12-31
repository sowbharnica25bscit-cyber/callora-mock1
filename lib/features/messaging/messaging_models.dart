/// Type of conversation thread in Callora messaging.
enum ChatThreadType {
  group('Group'),
  private('Private');

  const ChatThreadType(this.label);

  final String label;
}

/// Individual message supporting text, image placeholder, read receipt,
/// and moderation state.
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.senderName,
    required this.text,
    required this.sentAt,
    this.isMine = false,
    this.isRead = false,
    this.imageLabel,
    this.isFlagged = false,
    this.isRemovedByModerator = false,
  });

  final String id;
  final String senderName;
  final String text;
  final DateTime sentAt;
  final bool isMine;
  final bool isRead;
  final String? imageLabel;
  final bool isFlagged;
  final bool isRemovedByModerator;

  ChatMessage copyWith({
    bool? isFlagged,
    bool? isRemovedByModerator,
  }) {
    return ChatMessage(
      id: id,
      senderName: senderName,
      text: text,
      sentAt: sentAt,
      isMine: isMine,
      isRead: isRead,
      imageLabel: imageLabel,
      isFlagged: isFlagged ?? this.isFlagged,
      isRemovedByModerator: isRemovedByModerator ?? this.isRemovedByModerator,
    );
  }
}

/// Represents a private or group chat thread.
class ChatThread {
  const ChatThread({
    required this.id,
    required this.title,
    required this.type,
    required this.messages,
  });

  final String id;
  final String title;
  final ChatThreadType type;
  final List<ChatMessage> messages;

  ChatThread copyWith({List<ChatMessage>? messages}) => ChatThread(
        id: id,
        title: title,
        type: type,
        messages: messages ?? this.messages,
      );
}

List<ChatThread> buildDefaultChatThreads() => [
      ChatThread(
        id: 'thr-1',
        title: 'Oakridge East Group',
        type: ChatThreadType.group,
        messages: [
          ChatMessage(
            id: 'm-1',
            senderName: 'Ananya Rao',
            text: 'Gate B lighting has been repaired.',
            sentAt: DateTime(2026, 12, 31, 9, 10),
            isRead: true,
          ),
          ChatMessage(
            id: 'm-2',
            senderName: 'You',
            text: 'Thanks for the quick update!',
            sentAt: DateTime(2026, 12, 31, 9, 14),
            isMine: true,
            isRead: true,
          ),
        ],
      ),
      ChatThread(
        id: 'thr-2',
        title: 'Vikram Patel',
        type: ChatThreadType.private,
        messages: [
          ChatMessage(
            id: 'm-3',
            senderName: 'Vikram Patel',
            text: 'Attached the updated meeting point photo.',
            sentAt: DateTime(2026, 12, 31, 8, 40),
            imageLabel: 'North Park Gate Photo',
            isRead: true,
          ),
        ],
      ),
    ];
