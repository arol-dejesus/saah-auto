import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color _accent = Color(0xFFFF7E1E);

class FavoriteCarsPage extends StatelessWidget {
  const FavoriteCarsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SectionScaffold(
      title: 'My Favorite Cars',
      child: Column(
        children: const [
          _SimpleItemCard(
            icon: Icons.favorite_rounded,
            title: 'Toyota Corolla 2020',
            subtitle: '25,400 USD',
          ),
          SizedBox(height: 10),
          _SimpleItemCard(
            icon: Icons.favorite_rounded,
            title: 'Honda CR-V 2021',
            subtitle: '31,900 USD',
          ),
          SizedBox(height: 10),
          _SimpleItemCard(
            icon: Icons.favorite_rounded,
            title: 'Hyundai Tucson 2019',
            subtitle: '22,600 USD',
          ),
        ],
      ),
    );
  }
}

class RecentlyViewedPage extends StatelessWidget {
  const RecentlyViewedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SectionScaffold(
      title: 'Recently Viewed',
      child: Column(
        children: const [
          _SimpleItemCard(
            icon: Icons.history_rounded,
            title: 'Ford Escape 2022',
            subtitle: 'Viewed today',
          ),
          SizedBox(height: 10),
          _SimpleItemCard(
            icon: Icons.history_rounded,
            title: 'Nissan Rogue 2020',
            subtitle: 'Viewed yesterday',
          ),
          SizedBox(height: 10),
          _SimpleItemCard(
            icon: Icons.history_rounded,
            title: 'Kia Sportage 2018',
            subtitle: 'Viewed 2 days ago',
          ),
        ],
      ),
    );
  }
}

class PriceAlertsPage extends StatefulWidget {
  const PriceAlertsPage({super.key});

  @override
  State<PriceAlertsPage> createState() => _PriceAlertsPageState();
}

class _PriceAlertsPageState extends State<PriceAlertsPage> {
  bool _toyotaAlert = true;
  bool _hondaAlert = true;
  bool _bmwAlert = false;

  @override
  Widget build(BuildContext context) {
    return _SectionScaffold(
      title: 'Price Alerts',
      child: Column(
        children: [
          _SwitchItemCard(
            title: 'Toyota Corolla 2020',
            subtitle: 'Notify me when price changes',
            value: _toyotaAlert,
            onChanged: (value) => setState(() => _toyotaAlert = value),
          ),
          const SizedBox(height: 10),
          _SwitchItemCard(
            title: 'Honda CR-V 2021',
            subtitle: 'Notify me when price drops',
            value: _hondaAlert,
            onChanged: (value) => setState(() => _hondaAlert = value),
          ),
          const SizedBox(height: 10),
          _SwitchItemCard(
            title: 'BMW X3 2019',
            subtitle: 'Notify me when new offers appear',
            value: _bmwAlert,
            onChanged: (value) => setState(() => _bmwAlert = value),
          ),
        ],
      ),
    );
  }
}

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SectionScaffold(
      title: 'Payment Methods',
      child: Column(
        children: const [
          _SimpleItemCard(
            icon: Icons.account_balance_wallet_rounded,
            title: 'Orange Money',
            subtitle: '+237 6XX XX XX XX',
          ),
          SizedBox(height: 10),
          _SimpleItemCard(
            icon: Icons.payments_rounded,
            title: 'MTN MoMo',
            subtitle: '+237 6YY YY YY YY',
          ),
        ],
      ),
    );
  }
}

class AccountInformationPage extends StatelessWidget {
  const AccountInformationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return _SectionScaffold(
      title: 'Account Information',
      child: Column(
        children: const [
          _SimpleItemCard(
            icon: Icons.person_outline_rounded,
            title: 'Full Name',
            subtitle: 'Marcus T. Richardson',
          ),
          SizedBox(height: 10),
          _SimpleItemCard(
            icon: Icons.mail_outline_rounded,
            title: 'Email',
            subtitle: 'marcus.richardson@email.com',
          ),
          SizedBox(height: 10),
          _SimpleItemCard(
            icon: Icons.phone_outlined,
            title: 'Phone',
            subtitle: '+237 6ZZ ZZ ZZ ZZ',
          ),
        ],
      ),
    );
  }
}

class _SectionScaffold extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionScaffold({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFFFBF7),
        title: Text(
          title,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w700,
            color: const Color(0xFF121A2C),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}

class _SimpleItemCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SimpleItemCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1E4),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: _accent, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF101B31),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF7F7264),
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

class _SwitchItemCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchItemCard({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.notifications_active_outlined, color: _accent),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF101B31),
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF7F7264),
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeThumbColor: _accent,
            activeTrackColor: _accent.withValues(alpha: 0.35),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
