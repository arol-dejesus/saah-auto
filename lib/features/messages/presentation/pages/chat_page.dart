import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:saah_auto/core/constants/app_colors.dart';
import 'package:saah_auto/shared/models/message.dart';

class ChatPage extends StatefulWidget {
  final Conversation conversation;
  final bool isEmbedded;

  const ChatPage({
    super.key,
    required this.conversation,
    this.isEmbedded = false,
  });

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late List<Message> _messages;

  @override
  void initState() {
    super.initState();
    _messages = _getMockMessages();
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatBody = Column(
      children: [
        _ChatHeader(
          conversation: widget.conversation,
          isEmbedded: widget.isEmbedded,
          onBack: () => Navigator.pop(context),
        ),
        _buildListingBanner(),
        _buildSafetyBanner(),
        Expanded(child: _buildMessagesList()),
        _buildMessageInput(),
      ],
    );

    if (widget.isEmbedded) {
      return Container(color: AppColors.background, child: chatBody);
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(child: chatBody),
    );
  }

  Widget _buildMessagesList() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        final isSent = message.senderId == 'me';
        final showTimestamp =
            index == 0 ||
            message.timestamp
                    .difference(_messages[index - 1].timestamp)
                    .inMinutes
                    .abs() >
                20;

        return Column(
          children: [
            if (showTimestamp) _buildTimestamp(message.timestamp),
            _MessageBubble(message: message, isSent: isSent),
          ],
        );
      },
    );
  }

  Widget _buildListingBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              widget.conversation.carImageUrl,
              width: 62,
              height: 62,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.conversation.carTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF12213C),
                  ),
                ),
                Text(
                  widget.conversation.carPrice,
                  style: GoogleFonts.outfit(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFFFF7E1E),
                  ),
                ),
                Text(
                  'Listing details shared in this chat',
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    color: const Color(0xFF8A97AC),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Text(
              'View',
              style: GoogleFonts.outfit(
                color: const Color(0xFFFF7E1E),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7E7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.shield_outlined, color: Color(0xFFF57C00), size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Keep transactions and payment proofs inside the app.',
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: const Color(0xFF72502D),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimestamp(DateTime timestamp) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        DateFormat('EEE, MMM d • h:mm a').format(timestamp),
        style: GoogleFonts.outfit(
          fontSize: 11,
          color: const Color(0xFF97A2B6),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      decoration: const BoxDecoration(color: Colors.white),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.add_circle_outline_rounded),
              color: const Color(0xFF74839B),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F7FD),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: TextField(
                  controller: _messageController,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => _sendMessage(),
                  style: GoogleFonts.outfit(fontSize: 15),
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: GoogleFonts.outfit(
                      color: const Color(0xFF96A1B7),
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFFFF7E1E),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                onPressed: _sendMessage,
                icon: const Icon(Icons.send_rounded),
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) {
      return;
    }

    setState(() {
      _messages.add(
        Message(
          id: 'm${DateTime.now().microsecondsSinceEpoch}',
          senderId: 'me',
          content: text,
          timestamp: DateTime.now(),
          isRead: false,
        ),
      );
      _messageController.clear();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  void _scrollToBottom() {
    if (!_scrollController.hasClients) {
      return;
    }
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent + 140,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  List<Message> _getMockMessages() {
    return [
      Message(
        id: 'm1',
        senderId: widget.conversation.otherUser.id,
        content: 'Hi! Are you still interested in the Honda Civic?',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        isRead: true,
      ),
      Message(
        id: 'm2',
        senderId: 'me',
        content: 'Yes, I am. Can you send the maintenance records?',
        timestamp: DateTime.now().subtract(
          const Duration(hours: 1, minutes: 55),
        ),
        isRead: true,
      ),
      Message(
        id: 'm3',
        senderId: widget.conversation.otherUser.id,
        content: 'Here is the file you requested.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
        isRead: false,
        attachment: const MessageAttachment(
          fileName: 'Maintenance_Log.pdf',
          fileSize: '2.4 MB',
          fileType: 'pdf',
        ),
      ),
    ];
  }
}

class _ChatHeader extends StatelessWidget {
  final Conversation conversation;
  final bool isEmbedded;
  final VoidCallback onBack;

  const _ChatHeader({
    required this.conversation,
    required this.isEmbedded,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.96)),
      child: Row(
        children: [
          if (!isEmbedded) ...[
            IconButton(
              onPressed: onBack,
              icon: const Icon(Icons.arrow_back_rounded),
              color: const Color(0xFF1A2741),
            ),
          ],
          Stack(
            children: [
              const CircleAvatar(
                radius: 21,
                backgroundColor: Color(0xFFFFE4CC),
                child: Icon(
                  Icons.person_rounded,
                  size: 22,
                  color: Color(0xFF7C4A1D),
                ),
              ),
              if (conversation.otherUser.isOnline)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: const Color(0xFF31B76E),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        conversation.otherUser.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF16233D),
                        ),
                      ),
                    ),
                    if (conversation.otherUser.isVerified) ...[
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.verified_rounded,
                        size: 15,
                        color: Color(0xFFFF7E1E),
                      ),
                    ],
                  ],
                ),
                Text(
                  conversation.otherUser.isOnline ? 'Online now' : 'Offline',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: conversation.otherUser.isOnline
                        ? const Color(0xFF31B76E)
                        : const Color(0xFF8D99AE),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call_outlined),
            color: const Color(0xFF6A7790),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_horiz_rounded),
            color: const Color(0xFF6A7790),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final Message message;
  final bool isSent;

  const _MessageBubble({required this.message, required this.isSent});

  @override
  Widget build(BuildContext context) {
    final bubbleMaxWidth = math.min(
      MediaQuery.sizeOf(context).width * 0.72,
      420.0,
    );

    return Align(
      alignment: isSent ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        constraints: BoxConstraints(maxWidth: bubbleMaxWidth),
        child: Column(
          crossAxisAlignment: isSent
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            if (message.attachment != null) _buildAttachment(),
            if (message.content.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 11,
                ),
                decoration: BoxDecoration(
                  color: isSent ? const Color(0xFFFF7E1E) : Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: const Radius.circular(16),
                    topRight: const Radius.circular(16),
                    bottomLeft: Radius.circular(isSent ? 16 : 5),
                    bottomRight: Radius.circular(isSent ? 5 : 16),
                  ),
                ),
                child: Text(
                  message.content,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: isSent ? Colors.white : const Color(0xFF1A1A1A),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  DateFormat('h:mm a').format(message.timestamp),
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    color: const Color(0xFF97A2B6),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (isSent) ...[
                  const SizedBox(width: 4),
                  Icon(
                    message.isRead ? Icons.done_all : Icons.done,
                    size: 14,
                    color: message.isRead
                        ? const Color(0xFF31B76E)
                        : const Color(0xFF97A2B6),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachment() {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isSent ? const Color(0xFFFFEBDD) : Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFFF5B5B),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.picture_as_pdf,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.attachment!.fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
                Text(
                  '${message.attachment!.fileSize} • ${message.attachment!.fileType.toUpperCase()}',
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    color: const Color(0xFF75839B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
