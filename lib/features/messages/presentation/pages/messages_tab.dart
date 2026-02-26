import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:saah_auto/core/constants/app_colors.dart';
import 'package:saah_auto/features/messages/presentation/pages/chat_page.dart';
import 'package:saah_auto/shared/models/message.dart';

class MessagesTab extends StatefulWidget {
  const MessagesTab({super.key});

  @override
  State<MessagesTab> createState() => _MessagesTabState();
}

class _MessagesTabState extends State<MessagesTab> {
  late final List<Conversation> _allConversations;
  Conversation? _selectedConversation;
  String _query = '';
  bool _unreadOnly = false;

  @override
  void initState() {
    super.initState();
    _allConversations = _getMockConversations();
    _selectedConversation = _allConversations.isNotEmpty
        ? _allConversations.first
        : null;
  }

  @override
  Widget build(BuildContext context) {
    final conversations = _filteredConversations();
    _syncSelectedConversation(conversations);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 940;
          return isDesktop
              ? _buildDesktopLayout(conversations)
              : _buildMobileLayout(conversations);
        },
      ),
    );
  }

  Widget _buildMobileLayout(List<Conversation> conversations) {
    return SafeArea(
      child: Column(
        children: [
          _buildTopBar(),
          _buildSearchAndFilters(),
          Expanded(
            child: conversations.isEmpty
                ? const _EmptyListState()
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
                    itemCount: conversations.length,
                    itemBuilder: (context, index) {
                      final conversation = conversations[index];
                      return _ConversationCard(
                        conversation: conversation,
                        isSelected: false,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ChatPage(conversation: conversation),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(List<Conversation> conversations) {
    return SafeArea(
      child: Row(
        children: [
          SizedBox(
            width: 410,
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 14, 8, 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  _buildTopBar(),
                  _buildSearchAndFilters(),
                  Expanded(
                    child: conversations.isEmpty
                        ? const _EmptyListState()
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(10, 6, 10, 12),
                            itemCount: conversations.length,
                            itemBuilder: (context, index) {
                              final conversation = conversations[index];
                              return _ConversationCard(
                                conversation: conversation,
                                isSelected:
                                    _selectedConversation?.id ==
                                    conversation.id,
                                onTap: () {
                                  setState(() {
                                    _selectedConversation = conversation;
                                  });
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.fromLTRB(8, 14, 16, 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: _selectedConversation == null
                  ? const _EmptyChatState()
                  : ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: ChatPage(
                        conversation: _selectedConversation!,
                        isEmbedded: true,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Row(
        children: [
          Text(
            'Messages',
            style: GoogleFonts.outfit(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF111D34),
            ),
          ),
          const Spacer(),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.edit_outlined),
              color: const Color(0xFF5F6D85),
              tooltip: 'New message',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF3F7FD),
              borderRadius: BorderRadius.circular(14),
            ),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _query = value.trim().toLowerCase();
                });
              },
              style: GoogleFonts.outfit(fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Search by name, car, or message',
                hintStyle: GoogleFonts.outfit(
                  color: const Color(0xFF8E9AAF),
                  fontSize: 14,
                ),
                border: InputBorder.none,
                prefixIcon: const Icon(Icons.search_rounded),
                prefixIconColor: const Color(0xFF8391A8),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _FilterPill(
                label: 'All',
                isActive: !_unreadOnly,
                onTap: () => setState(() => _unreadOnly = false),
              ),
              const SizedBox(width: 8),
              _FilterPill(
                label: 'Unread',
                isActive: _unreadOnly,
                onTap: () => setState(() => _unreadOnly = true),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Conversation> _filteredConversations() {
    return _allConversations.where((conversation) {
      if (_unreadOnly && conversation.unreadCount == 0) {
        return false;
      }
      if (_query.isEmpty) {
        return true;
      }

      final searchableText =
          '${conversation.otherUser.name} ${conversation.carTitle} ${conversation.lastMessage.content}'
              .toLowerCase();
      return searchableText.contains(_query);
    }).toList();
  }

  void _syncSelectedConversation(List<Conversation> filtered) {
    if (filtered.isEmpty) {
      _selectedConversation = null;
      return;
    }

    if (_selectedConversation == null) {
      _selectedConversation = filtered.first;
      return;
    }

    final exists = filtered.any((c) => c.id == _selectedConversation!.id);
    if (!exists) {
      _selectedConversation = filtered.first;
    }
  }

  List<Conversation> _getMockConversations() {
    return [
      Conversation(
        id: '1',
        otherUser: const ConversationUser(
          id: 'u1',
          name: 'Alex Thompson',
          avatarUrl: 'assets/images/avatar.png',
          isOnline: true,
          isVerified: true,
        ),
        carId: 'c1',
        carTitle: '2018 Honda Civic',
        carPrice: '\$18,500',
        carImageUrl: 'assets/images/hero_car.png',
        lastMessage: Message(
          id: 'm1',
          senderId: 'u1',
          content: 'Here is the file you requested.',
          timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
          isRead: false,
        ),
        unreadCount: 2,
      ),
      Conversation(
        id: '2',
        otherUser: const ConversationUser(
          id: 'u2',
          name: 'Sarah Miller',
          avatarUrl: 'assets/images/avatar.png',
          isOnline: false,
          isVerified: false,
        ),
        carId: 'c2',
        carTitle: '2020 Toyota Camry',
        carPrice: '\$24,900',
        carImageUrl: 'assets/images/hero_car.png',
        lastMessage: Message(
          id: 'm2',
          senderId: 'me',
          content: 'Is the car still available?',
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          isRead: true,
        ),
        unreadCount: 0,
      ),
      Conversation(
        id: '3',
        otherUser: const ConversationUser(
          id: 'u3',
          name: 'John Davis',
          avatarUrl: 'assets/images/avatar.png',
          isOnline: true,
          isVerified: true,
        ),
        carId: 'c3',
        carTitle: '2019 BMW 3 Series',
        carPrice: '\$32,000',
        carImageUrl: 'assets/images/hero_car.png',
        lastMessage: Message(
          id: 'm3',
          senderId: 'me',
          content: 'What\'s your best price?',
          timestamp: DateTime.now().subtract(const Duration(hours: 5)),
          isRead: true,
        ),
        unreadCount: 0,
      ),
    ];
  }
}

class _ConversationCard extends StatelessWidget {
  final Conversation conversation;
  final bool isSelected;
  final VoidCallback onTap;

  const _ConversationCard({
    required this.conversation,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final timeAgo = _formatTimestamp(conversation.lastMessage.timestamp);
    final isUnread = conversation.unreadCount > 0;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFF3E8) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFF7E1E)
                : const Color(0xFFE4EAF5),
          ),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                const CircleAvatar(
                  radius: 23,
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
                        color: const Color(0xFF32B36C),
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
                      Expanded(
                        child: Text(
                          conversation.otherUser.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF15233D),
                          ),
                        ),
                      ),
                      if (conversation.otherUser.isVerified)
                        const Icon(
                          Icons.verified_rounded,
                          color: Color(0xFFFF7E1E),
                          size: 14,
                        ),
                      const SizedBox(width: 6),
                      Text(
                        timeAgo,
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          color: const Color(0xFF8A96AA),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          conversation.lastMessage.content,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            color: const Color(0xFF4F5E78),
                            fontWeight: isUnread
                                ? FontWeight.w700
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                      if (isUnread) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF7E1E),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${conversation.unreadCount}',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F7FD),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${conversation.carTitle} • ${conversation.carPrice}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 11,
                        color: const Color(0xFF5F6D85),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m';
    }
    if (difference.inHours < 24) {
      return '${difference.inHours}h';
    }
    if (difference.inDays < 7) {
      return '${difference.inDays}d';
    }
    return DateFormat('MMM d').format(timestamp);
  }
}

class _FilterPill extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterPill({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFFF7E1E) : const Color(0xFFF0F4FB),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isActive ? Colors.white : const Color(0xFF5F6D85),
          ),
        ),
      ),
    );
  }
}

class _EmptyListState extends StatelessWidget {
  const _EmptyListState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.chat_bubble_outline_rounded,
            size: 56,
            color: Color(0xFFB4BFD2),
          ),
          const SizedBox(height: 10),
          Text(
            'No conversation found',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF75839B),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyChatState extends StatelessWidget {
  const _EmptyChatState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.forum_outlined, size: 68, color: Color(0xFFBAC4D5)),
          const SizedBox(height: 14),
          Text(
            'Select a conversation',
            style: GoogleFonts.outfit(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF6A7790),
            ),
          ),
        ],
      ),
    );
  }
}
