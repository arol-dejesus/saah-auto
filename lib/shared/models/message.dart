class MessageAttachment {
  final String fileName;
  final String fileSize;
  final String fileType; // 'pdf', 'image', etc.
  final String? fileUrl;

  const MessageAttachment({
    required this.fileName,
    required this.fileSize,
    required this.fileType,
    this.fileUrl,
  });
}

class Message {
  final String id;
  final String senderId;
  final String content;
  final DateTime timestamp;
  final bool isRead;
  final MessageAttachment? attachment;

  const Message({
    required this.id,
    required this.senderId,
    required this.content,
    required this.timestamp,
    this.isRead = false,
    this.attachment,
  });
}

class ConversationUser {
  final String id;
  final String name;
  final String avatarUrl;
  final bool isOnline;
  final bool isVerified;

  const ConversationUser({
    required this.id,
    required this.name,
    required this.avatarUrl,
    this.isOnline = false,
    this.isVerified = false,
  });
}

class Conversation {
  final String id;
  final ConversationUser otherUser;
  final String carId;
  final String carTitle;
  final String carPrice;
  final String carImageUrl;
  final Message lastMessage;
  final int unreadCount;

  const Conversation({
    required this.id,
    required this.otherUser,
    required this.carId,
    required this.carTitle,
    required this.carPrice,
    required this.carImageUrl,
    required this.lastMessage,
    this.unreadCount = 0,
  });
}
