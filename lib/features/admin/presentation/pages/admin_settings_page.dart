import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AdminSettingsPage extends StatelessWidget {
  const AdminSettingsPage({super.key});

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
                      constraints: const BoxConstraints(maxWidth: 1000),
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
                              'Platform Settings',
                              style: GoogleFonts.outfit(
                                fontSize: isDesktop ? 28 : 24,
                                fontWeight: FontWeight.w800,
                                color: const Color(0xFF101C34),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Manage platform configurations, fees, and system preferences.',
                              style: GoogleFonts.outfit(
                                fontSize: 14,
                                color: const Color(0xFF6F7B8F),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 30),
                            _buildSettingsGroup(
                              title: 'Financial Settings',
                              icon: Icons.account_balance_wallet_rounded,
                              iconColor: const Color(0xFF148046),
                              items: [
                                _SettingsItemData(
                                  title: 'Platform Commission',
                                  subtitle:
                                      'Set commission rate (currently 5%)',
                                  icon: Icons.percent_rounded,
                                ),
                                _SettingsItemData(
                                  title: 'Payment Methods',
                                  subtitle: 'Manage enabled payment gateways',
                                  icon: Icons.credit_card_rounded,
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            _buildSettingsGroup(
                              title: 'App Configuration',
                              icon: Icons.dashboard_customize_rounded,
                              iconColor: const Color(0xFFFF7E1E),
                              items: [
                                _SettingsItemData(
                                  title: 'Vehicle Categories',
                                  subtitle: 'Add or remove car categories',
                                  icon: Icons.category_rounded,
                                ),
                                _SettingsItemData(
                                  title: 'Supported Cities',
                                  subtitle: 'Manage locations for listings',
                                  icon: Icons.location_city_rounded,
                                ),
                                _SettingsItemData(
                                  title: 'Verification Criteria',
                                  subtitle:
                                      'Update rules for seller verification',
                                  icon: Icons.verified_user_rounded,
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            _buildSettingsGroup(
                              title: 'System Preferences',
                              icon: Icons.settings_system_daydream_rounded,
                              iconColor: const Color(0xFF4F46E5),
                              items: [
                                _SettingsItemData(
                                  title: 'Email Notifications',
                                  subtitle: 'Configure automated emails',
                                  icon: Icons.email_rounded,
                                ),
                                _SettingsItemData(
                                  title: 'Admin Roles',
                                  subtitle: 'Manage admin access levels',
                                  icon: Icons.admin_panel_settings_rounded,
                                ),
                                _SettingsItemData(
                                  title: 'Server Logs',
                                  subtitle: 'View backend activity logs',
                                  icon: Icons.data_usage_rounded,
                                  isDestructive: false,
                                ),
                              ],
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

  Widget _buildSettingsGroup({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<_SettingsItemData> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF101C34),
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
                color: const Color(0xFF0B1F43).withValues(alpha: 0.04),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (context, index) =>
                const Divider(height: 1, indent: 64, color: Color(0xFFF1F5F9)),
            itemBuilder: (context, index) {
              final item = items[index];
              return ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                leading: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: item.isDestructive
                        ? const Color(0xFFFEE2E2)
                        : const Color(0xFFF8FAFC),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    item.icon,
                    color: item.isDestructive
                        ? const Color(0xFFEF4444)
                        : const Color(0xFF64748B),
                    size: 20,
                  ),
                ),
                title: Text(
                  item.title,
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: item.isDestructive
                        ? const Color(0xFFEF4444)
                        : const Color(0xFF1E293B),
                  ),
                ),
                subtitle: Text(
                  item.subtitle,
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF94A0B6),
                  ),
                ),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFFCBD5E1),
                ),
                onTap: () {},
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SettingsItemData {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isDestructive;

  _SettingsItemData({
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isDestructive = false,
  });
}
