import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saah_auto/features/profile/presentation/pages/identity_verification_page.dart';
import 'package:saah_auto/features/profile/presentation/pages/profile_section_pages.dart';

class ProfilePage extends StatelessWidget {
  static const Color _accent = Color(0xFFFF7E1E);
  final bool isSeller;

  const ProfilePage({super.key, this.isSeller = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFBF7),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.settings_outlined, color: Color(0xFF121A2C)),
          onPressed: () {},
        ),
        centerTitle: true,
        title: Text(
          'Profile',
          style: GoogleFonts.outfit(
            color: const Color(0xFF121A2C),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Color(0xFF121A2C)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ProfileHeaderCard(isSeller: isSeller),
            const SizedBox(height: 14),
            if (isSeller) ...[
              _SellerStatsCard(),
              const SizedBox(height: 14),
              _PrimaryActionButton(
                label: 'Post a New Car',
                icon: Icons.add_circle_outline_rounded,
                onTap: () {},
              ),
              const SizedBox(height: 14),
            ] else ...[
              _PrimaryActionButton(
                label: 'Become a Seller',
                icon: Icons.storefront_outlined,
                onTap: () {},
              ),
              const SizedBox(height: 14),
            ],
            _MenuSection(
              title: isSeller ? 'Marketplace' : 'Buyer Activity',
              entries: isSeller
                  ? [
                      _MenuEntry(
                        icon: Icons.directions_car_outlined,
                        title: 'My Listings',
                        subtitle: 'Manage your active cars',
                        onTap: () {},
                      ),
                      _MenuEntry(
                        icon: Icons.favorite_border_rounded,
                        title: 'Saved Cars',
                        subtitle: 'Your favorites and watchlist',
                        onTap: () {},
                      ),
                      _MenuEntry(
                        icon: Icons.chat_bubble_outline_rounded,
                        title: 'Messages',
                        subtitle: 'Unread conversations',
                        badgeText: '3',
                        onTap: () {},
                      ),
                    ]
                  : [
                      _MenuEntry(
                        icon: Icons.favorite_border_rounded,
                        title: 'My Favorite Cars',
                        subtitle: '12 saved vehicles',
                        badgeText: '12',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const FavoriteCarsPage(),
                            ),
                          );
                        },
                      ),
                      _MenuEntry(
                        icon: Icons.history_rounded,
                        title: 'Recently Viewed',
                        subtitle: 'Continue where you left off',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RecentlyViewedPage(),
                            ),
                          );
                        },
                      ),
                      _MenuEntry(
                        icon: Icons.notifications_active_outlined,
                        title: 'Price Alerts',
                        subtitle: '2 alerts enabled',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PriceAlertsPage(),
                            ),
                          );
                        },
                      ),
                    ],
            ),
            const SizedBox(height: 14),
            _MenuSection(
              title: 'Account & Security',
              entries: [
                _MenuEntry(
                  icon: Icons.verified_user_outlined,
                  title: 'Identity Verification',
                  subtitle: 'Recommended for safer transactions',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const IdentityVerificationPage(),
                      ),
                    );
                  },
                ),
                _MenuEntry(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'Payment Methods',
                  subtitle: 'Manage Orange Money and MoMo',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PaymentMethodsPage(),
                      ),
                    );
                  },
                ),
                _MenuEntry(
                  icon: Icons.person_outline_rounded,
                  title: 'Account Information',
                  subtitle: 'Update your profile details',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AccountInformationPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeaderCard extends StatelessWidget {
  final bool isSeller;

  const _ProfileHeaderCard({required this.isSeller});

  @override
  Widget build(BuildContext context) {
    final roleLabel = isSeller ? 'Verified dealer' : 'Buyer account';
    final name = isSeller ? 'Alex Harrison' : 'Marcus T. Richardson';
    final memberSince = isSeller
        ? 'Member since Oct 2022'
        : 'Member since Mar 2023';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFFFF), Color(0xFFFFF4EA)],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFFF7E1E), width: 2),
                ),
                child: const CircleAvatar(
                  radius: 34,
                  backgroundImage: AssetImage('assets/images/avatar.png'),
                  backgroundColor: Color(0xFFEEE5D8),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSeller
                        ? const Color(0xFF1FA95F)
                        : const Color(0xFFFF7E1E),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF101B31),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  memberSince,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    color: const Color(0xFF7A6E61),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isSeller
                        ? const Color(0xFFEAF9F0)
                        : const Color(0xFFFFEDD9),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    roleLabel.toUpperCase(),
                    style: GoogleFonts.outfit(
                      fontSize: 10,
                      letterSpacing: 0.6,
                      fontWeight: FontWeight.w700,
                      color: isSeller
                          ? const Color(0xFF15803D)
                          : const Color(0xFFB34B08),
                    ),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            style: IconButton.styleFrom(backgroundColor: Colors.white),
            icon: const Icon(
              Icons.edit_outlined,
              color: Color(0xFF8A7B6B),
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}

class _SellerStatsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(value: '12', label: 'Cars sold'),
          _StatItem(value: '4', label: 'Active'),
          _StatItem(value: '4.9', label: 'Rating', showStar: true),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final bool showStar;

  const _StatItem({
    required this.value,
    required this.label,
    this.showStar = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF101B31),
              ),
            ),
            if (showStar) ...[
              const SizedBox(width: 3),
              const Icon(
                Icons.star_rounded,
                size: 16,
                color: ProfilePage._accent,
              ),
            ],
          ],
        ),
        Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 11,
            color: const Color(0xFF857666),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _PrimaryActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _PrimaryActionButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: Colors.white),
        label: Text(
          label,
          style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: ProfilePage._accent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  final String title;
  final List<_MenuEntry> entries;

  const _MenuSection({required this.title, required this.entries});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: GoogleFonts.outfit(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
              color: const Color(0xFF907D68),
            ),
          ),
          const SizedBox(height: 8),
          ...entries.map((entry) => _MenuTile(entry: entry)),
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final _MenuEntry entry;

  const _MenuTile({required this.entry});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: entry.onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 2),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1E4),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(entry.icon, size: 19, color: ProfilePage._accent),
      ),
      title: Text(
        entry.title,
        style: GoogleFonts.outfit(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF101B31),
        ),
      ),
      subtitle: entry.subtitle == null
          ? null
          : Text(
              entry.subtitle!,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF7F7264),
              ),
            ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (entry.badgeText != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: ProfilePage._accent,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                entry.badgeText!,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14,
            color: Color(0xFFA89583),
          ),
        ],
      ),
    );
  }
}

class _MenuEntry {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? badgeText;
  final VoidCallback onTap;

  const _MenuEntry({
    required this.icon,
    required this.title,
    this.subtitle,
    this.badgeText,
    required this.onTap,
  });
}
