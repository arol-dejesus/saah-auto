import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:saah_auto/features/admin/presentation/pages/verification_list_page.dart';
import 'package:saah_auto/features/admin/presentation/pages/pending_listings_page.dart';
import 'package:saah_auto/features/admin/presentation/pages/admin_users_list_page.dart';
import 'package:saah_auto/features/admin/presentation/pages/admin_settings_page.dart';
import 'package:saah_auto/core/constants/app_colors.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _selectedIndex = 0;
  static const Color _accent = Color(0xFFFF7E1E);

  Widget get _activePage {
    switch (_selectedIndex) {
      case 0:
        return _buildDashboardContent();
      case 1:
        return const VerificationListPage(showBackButton: false);
      case 2:
        return const PendingListingsPage(showBackButton: false);
      case 3:
        return const AdminUsersListPage();
      case 4:
        return const AdminSettingsPage();
      default:
        return _buildDashboardContent();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 900;
          return Stack(
            children: [
              const Positioned.fill(child: _AdminBackground()),
              Positioned.fill(
                child: isDesktop ? _buildDesktopLayout() : _activePage,
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: MediaQuery.of(context).size.width < 900
          ? _buildBottomNavBar()
          : null,
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        Container(
          width: 90,
          color: Colors.white,
          child: NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            labelType: NavigationRailLabelType.all,
            backgroundColor: Colors.white,
            selectedIconTheme: const IconThemeData(color: _accent),
            unselectedIconTheme: const IconThemeData(color: Color(0xFF7D8AA2)),
            selectedLabelTextStyle: GoogleFonts.outfit(
              color: _accent,
              fontWeight: FontWeight.w700,
            ),
            unselectedLabelTextStyle: GoogleFonts.outfit(
              color: const Color(0xFF7D8AA2),
              fontWeight: FontWeight.w600,
            ),
            useIndicator: true,
            indicatorColor: _accent.withValues(alpha: 0.1),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.grid_view_rounded),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.admin_panel_settings_outlined),
                label: Text('Sellers'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.checklist_rtl_rounded),
                label: Text('Listings'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.people_outline_rounded),
                label: Text('Users'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                label: Text('Settings'),
              ),
            ],
          ),
        ),
        const VerticalDivider(width: 1, thickness: 1),
        Expanded(child: _activePage),
      ],
    );
  }

  BottomNavigationBar _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: (index) => setState(() => _selectedIndex = index),
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: _accent,
      unselectedItemColor: const Color(0xFF8D9AAE),
      showSelectedLabels: true,
      showUnselectedLabels: true,
      selectedLabelStyle: GoogleFonts.outfit(
        fontWeight: FontWeight.w600,
        fontSize: 11,
      ),
      unselectedLabelStyle: GoogleFonts.outfit(
        fontWeight: FontWeight.w500,
        fontSize: 11,
      ),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.grid_view_rounded),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.admin_panel_settings_outlined),
          label: 'Sellers',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.checklist_rtl_rounded),
          label: 'Listings',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people_outline_rounded),
          label: 'Users',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          label: 'Settings',
        ),
      ],
    );
  }

  Widget _buildDashboardContent() {
    final isDesktop = MediaQuery.of(context).size.width >= 900;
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
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Good morning,',
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                color: const Color(0xFF6F7B8F),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'System Admin',
                              style: GoogleFonts.outfit(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF101C34),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.82),
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                icon: const Icon(
                                  Icons.notifications_none_rounded,
                                  color: Color(0xFF101C34),
                                ),
                                onPressed: () {},
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                border: Border.all(color: _accent, width: 2),
                                shape: BoxShape.circle,
                              ),
                              child: const CircleAvatar(
                                radius: 20,
                                backgroundImage: AssetImage(
                                  'assets/images/avatar.png',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Stats section
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      child: Row(
                        children: [
                          _buildPremiumStatCard(
                            title: 'TOTAL SELLERS',
                            value: '1,240',
                            icon: Icons.people_outline_rounded,
                            increment: '+5%',
                          ),
                          const SizedBox(width: 12),
                          _buildPremiumStatCard(
                            title: 'PENDING REVIEWS',
                            value: '12',
                            icon: Icons.verified_user_outlined,
                            actionRequired: true,
                          ),
                          const SizedBox(width: 12),
                          _buildPremiumStatCard(
                            title: 'ACTIVE LISTINGS',
                            value: '3,450',
                            icon: Icons.directions_car_outlined,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),
                    Text(
                      'Quick Actions',
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF101C34),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildActionCard(
                            label: 'Verify Sellers',
                            icon: Icons.person_add_alt_1_rounded,
                            color: const Color(0xFF4F46E5),
                            onTap: () => setState(() => _selectedIndex = 1),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildActionCard(
                            label: 'Review Listings',
                            icon: Icons.checklist_rtl_rounded,
                            color: _accent,
                            onTap: () => setState(() => _selectedIndex = 2),
                          ),
                        ),
                        if (isDesktop) const SizedBox(width: 12),
                        if (isDesktop)
                          Expanded(
                            child: _buildActionCard(
                              label: 'Support Tickets',
                              icon: Icons.chat_bubble_outline_rounded,
                              color: const Color(0xFF148046),
                              onTap: () {},
                            ),
                          ),
                      ],
                    ),
                    if (!isDesktop) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildActionCard(
                              label: 'Support Tickets',
                              icon: Icons.chat_bubble_outline_rounded,
                              color: const Color(0xFF148046),
                              onTap: () {},
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Spacer(),
                        ],
                      ),
                    ],

                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Recent Activity',
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF101C34),
                          ),
                        ),
                        Text(
                          'See all',
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: _accent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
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
                      child: Column(
                        children: [
                          _buildActivityItem(
                            title: 'John Doe',
                            subtitle: 'Registered as a new Seller',
                            timestamp: '2m ago',
                            icon: Icons.person_rounded,
                            iconColor: const Color(0xFF4F46E5),
                            badge: 'Pending',
                          ),
                          const Divider(
                            height: 1,
                            indent: 64,
                            color: Color(0xFFF1F5F9),
                          ),
                          _buildActivityItem(
                            title: 'BMW M4 Competition',
                            subtitle: 'New listing requires review',
                            timestamp: '15m ago',
                            icon: Icons.directions_car_rounded,
                            iconColor: _accent,
                            badge: 'Review',
                          ),
                          const Divider(
                            height: 1,
                            indent: 64,
                            color: Color(0xFFF1F5F9),
                          ),
                          _buildActivityItem(
                            title: 'Sarah Smith',
                            subtitle: 'Updated listing: 2021 Audi RS6',
                            timestamp: '1h ago',
                            icon: Icons.edit_rounded,
                            iconColor: Colors.blueGrey,
                          ),
                          const Divider(
                            height: 1,
                            indent: 64,
                            color: Color(0xFFF1F5F9),
                          ),
                          _buildActivityItem(
                            title: 'Payment Gateway',
                            subtitle: 'System notification',
                            timestamp: '3h ago',
                            icon: Icons.credit_card_rounded,
                            iconColor: const Color(0xFF148046),
                          ),
                        ],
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
  }

  Widget _buildPremiumStatCard({
    required String title,
    required String value,
    required IconData icon,
    String? increment,
    bool actionRequired = false,
  }) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0B1F43).withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF1E4),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: _accent, size: 20),
              ),
              if (increment != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9F8F0),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    increment,
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF148046),
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ),
              if (actionRequired)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEEEE),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Action',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFD92D20),
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF101C34),
            ),
          ),
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 11,
              color: const Color(0xFF6F7B8F),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionCard({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.15)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                color: color,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem({
    required String title,
    required String subtitle,
    required String timestamp,
    required IconData icon,
    required Color iconColor,
    String? badge,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: const Color(0xFF101C34),
                      ),
                    ),
                    if (badge != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: _accent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          badge,
                          style: GoogleFonts.outfit(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: _accent,
                          ),
                        ),
                      ),
                  ],
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF6F7B8F),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Text(
            timestamp,
            style: GoogleFonts.outfit(
              color: const Color(0xFF94A0B6),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminBackground extends StatelessWidget {
  const _AdminBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFFEEF4FE),
                AppColors.background,
                const Color(0xFFFFF5EC),
              ],
              stops: const [0, 0.55, 1],
            ),
          ),
          child: const SizedBox.expand(),
        ),
        Positioned(
          top: -90,
          right: -90,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.1),
            ),
          ),
        ),
        Positioned(
          bottom: -120,
          left: -70,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFFFF7E1E).withValues(alpha: 0.09),
            ),
          ),
        ),
      ],
    );
  }
}
