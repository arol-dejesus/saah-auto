import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saah_auto/core/constants/app_colors.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Notifications',
          style: GoogleFonts.outfit(
            color: const Color(0xFF1A1A1A),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {},
            child: Text(
              'Mark all',
              style: GoogleFonts.outfit(
                color: const Color(0xFFFF7E1E),
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFE5E7EB).withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(30),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              labelColor: const Color(0xFFFF7E1E),
              unselectedLabelColor: const Color(0xFF6B7280),
              labelStyle: GoogleFonts.outfit(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              unselectedLabelStyle: GoogleFonts.outfit(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
              tabs: const [
                Tab(text: 'All'),
                Tab(text: 'Activity'),
                Tab(text: 'System'),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotificationsList(), // All
          _buildNotificationsList(filter: 'Activity'), // Activity
          _buildNotificationsList(filter: 'System'), // System
        ],
      ),
    );
  }

  Widget _buildNotificationsList({String? filter}) {
    // Mock data based on screenshot
    final allNotifications = [
      _NotificationItemData(
        type: 'message',
        title: 'New Message from Alex',
        description:
            'Is the 2021 BMW M3 still available for a test drive tomorrow?',
        timeAgo: '2m ago',
        isUnread: true,
      ),
      _NotificationItemData(
        type: 'price_drop',
        title: 'Price Drop: Audi A4',
        description:
            'A car in your watch list has dropped by \$1,200. Check it out!',
        timeAgo: '1h ago',
        isUnread: false,
      ),
      _NotificationItemData(
        type: 'verified',
        title: 'Account Verified',
        description:
            'Admin has approved your seller profile. You can now list cars.',
        timeAgo: '3h ago',
        isUnread: true,
      ),
      _NotificationItemData(
        type: 'alert',
        title: 'Identity Pending',
        description:
            'Please upload a clear photo of your ID to complete verification.',
        timeAgo: '5h ago',
        isUnread: false,
      ),
      _NotificationItemData(
        type: 'listing',
        title: 'New Listing Alert',
        description: 'A 2022 Tesla Model 3 just hit the market in your area.',
        timeAgo: 'Yesterday',
        isUnread: false,
      ),
      _NotificationItemData(
        type: 'welcome',
        title: 'Welcome to Marketplace!',
        description:
            'Thanks for joining. Start by browsing the latest listings or listing your own car.',
        timeAgo: '3d ago',
        isUnread: false,
      ),
    ];

    // Simple filtering logic purely for demo
    List<_NotificationItemData> filteredList = allNotifications;
    if (filter == 'Activity') {
      filteredList = allNotifications
          .where((n) => ['message', 'price_drop', 'listing'].contains(n.type))
          .toList();
    } else if (filter == 'System') {
      filteredList = allNotifications
          .where((n) => ['verified', 'alert', 'welcome'].contains(n.type))
          .toList();
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount:
          filteredList.length + 1, // +1 for "EARLIER THIS WEEK" header mock
      itemBuilder: (context, index) {
        if (index == filteredList.length) return const SizedBox(height: 80);

        final item = filteredList[index];

        // Inserting a header for demo purposes before the last item if it's "Welcome"
        if (item.type == 'welcome' && index > 0) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                child: Text(
                  'EARLIER THIS WEEK',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF9CA3AF),
                    letterSpacing: 1,
                  ),
                ),
              ),
              _NotificationItem(data: item),
            ],
          );
        }

        return _NotificationItem(data: item);
      },
    );
  }
}

class _NotificationItemData {
  final String type;
  final String title;
  final String description;
  final String timeAgo;
  final bool isUnread;

  _NotificationItemData({
    required this.type,
    required this.title,
    required this.description,
    required this.timeAgo,
    required this.isUnread,
  });
}

class _NotificationItem extends StatelessWidget {
  final _NotificationItemData data;

  const _NotificationItem({required this.data});

  @override
  Widget build(BuildContext context) {
    Color bgHighlight = data.isUnread
        ? const Color(0xFFFFF7ED) // Slight orange tint for unread
        : Colors.transparent;

    return Container(
      color: bgHighlight,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          _buildIcon(),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        data.title,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1A1A1A),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      data.timeAgo,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: data.isUnread
                            ? const Color(0xFFFF7E1E)
                            : const Color(0xFF9CA3AF),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  data.description,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: const Color(0xFF6B7280),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          if (data.isUnread) ...[
            const SizedBox(width: 8),
            Container(
              margin: const EdgeInsets.only(top: 6),
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFFFF7E1E),
                shape: BoxShape.circle,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildIcon() {
    IconData icon;
    Color color;
    Color bg;

    switch (data.type) {
      case 'message':
        icon = Icons.chat_bubble_outline;
        color = const Color(0xFFFF7E1E); // Orange
        bg = Colors.white; // White bg per screenshot for message
        break;
      case 'price_drop':
        icon = Icons.trending_down;
        color = const Color(0xFFFF7E1E);
        bg = const Color(0xFFF3F4F6); // Greyish
        break;
      case 'verified':
        icon = Icons.verified_user_outlined;
        color = const Color(0xFFFF7E1E);
        bg = Colors.white;
        break;
      case 'alert':
        icon = Icons.warning_amber_rounded; // Triangle alert
        color = const Color(0xFF854D0E); // Brownish
        bg = const Color(0xFFF3F4F6); // Greyish
        break;
      case 'listing':
        icon = Icons.directions_car_outlined;
        color = const Color(0xFFFF7E1E);
        bg = const Color(0xFFF3F4F6);
        break;
      case 'welcome':
        icon = Icons.celebration; // Party popper
        color = const Color(0xFF6B7280); // Grey
        bg = const Color(0xFFF3F4F6);
        break;
      default:
        icon = Icons.notifications_none;
        color = const Color(0xFF6B7280);
        bg = const Color(0xFFF3F4F6);
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bg,
        shape: BoxShape.circle,
        // Add shadow for white bg icons (message, verified)
        boxShadow: bg == Colors.white
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}
