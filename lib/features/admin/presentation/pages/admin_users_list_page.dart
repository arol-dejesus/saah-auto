import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminUsersListPage extends StatefulWidget {
  const AdminUsersListPage({super.key});

  @override
  State<AdminUsersListPage> createState() => _AdminUsersListPageState();
}

class _AdminUsersListPageState extends State<AdminUsersListPage> {
  final List<Map<String, dynamic>> _users = [
    {
      'id': '1',
      'name': 'Alex Johnson',
      'email': 'alex.j@example.com',
      'role': 'SELLER',
      'joined': 'Oct 12, 2023',
      'status': 'Active',
      'avatar': 'assets/images/avatar.png',
    },
    {
      'id': '2',
      'name': 'Sarah Smith',
      'email': 'sarah.smith@example.com',
      'role': 'BUYER',
      'joined': 'Nov 05, 2023',
      'status': 'Active',
      'avatar': 'assets/images/avatar.png',
    },
    {
      'id': '3',
      'name': 'Mike Ross',
      'email': 'mike.ross@example.com',
      'role': 'SELLER',
      'joined': 'Dec 01, 2023',
      'status': 'Pending Verification',
      'avatar': 'assets/images/avatar.png',
    },
    {
      'id': '4',
      'name': 'John Doe',
      'email': 'johndoe123@example.com',
      'role': 'BUYER',
      'joined': 'Jan 15, 2024',
      'status': 'Banned',
      'avatar': 'assets/images/avatar.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 900;
            final horizontalPadding = isDesktop ? 30.0 : 20.0;

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1240),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          20,
                          horizontalPadding,
                          80,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'User Management',
                              style: GoogleFonts.outfit(
                                fontSize: isDesktop ? 28 : 24,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF101C34),
                              ),
                            ),
                            const SizedBox(height: 16),
                            _buildSearchBar(),
                            const SizedBox(height: 24),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF0B1F43,
                                    ).withValues(alpha: 0.05),
                                    blurRadius: 16,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _users.length,
                                separatorBuilder: (context, index) =>
                                    const Divider(
                                      height: 1,
                                      indent: 20,
                                      endIndent: 20,
                                      color: Color(0xFFF1F5F9),
                                    ),
                                itemBuilder: (context, index) {
                                  final user = _users[index];
                                  return _buildUserListItem(user);
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0B1F43).withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          const Icon(Icons.search, color: Color(0xFF6F7B8F)),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search user by name, email or role...',
                hintStyle: GoogleFonts.outfit(color: const Color(0xFF94A0B6)),
                border: InputBorder.none,
              ),
            ),
          ),
          Container(
            margin: const EdgeInsets.all(6),
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFF7E1E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.filter_list_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserListItem(Map<String, dynamic> user) {
    Color getRoleColor(String role) {
      if (role == 'SELLER') return const Color(0xFF148046);
      if (role == 'BUYER') return const Color(0xFF4F46E5);
      return Colors.grey;
    }

    Color getStatusColor(String status) {
      if (status == 'Active') return const Color(0xFF148046);
      if (status == 'Banned') return const Color(0xFFD92D20);
      return const Color(0xFFFF7E1E); // Pending
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: AssetImage(user['avatar']),
            backgroundColor: Colors.grey.shade200,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user['name'],
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: const Color(0xFF101C34),
                  ),
                ),
                Text(
                  user['email'],
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF6F7B8F),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 4,
                alignment: WrapAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: getRoleColor(user['role']).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      user['role'],
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: getRoleColor(user['role']),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: getStatusColor(
                        user['status'],
                      ).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      user['status'],
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: getStatusColor(user['status']),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Joined: ${user['joined']}',
                style: GoogleFonts.outfit(
                  color: const Color(0xFF94A0B6),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.more_vert_rounded, color: Color(0xFF94A0B6)),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
