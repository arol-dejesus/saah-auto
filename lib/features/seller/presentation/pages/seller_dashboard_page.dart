import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:saah_auto/core/constants/app_colors.dart';
import 'package:saah_auto/features/messages/presentation/pages/messages_tab.dart';
import 'package:saah_auto/features/notifications/presentation/pages/notifications_page.dart';
import 'package:saah_auto/features/profile/presentation/pages/profile_page.dart';
import 'package:saah_auto/features/seller/presentation/pages/seller_add_car_page.dart';
import 'package:saah_auto/shared/models/car.dart';

class SellerDashboardPage extends StatefulWidget {
  const SellerDashboardPage({super.key});

  @override
  State<SellerDashboardPage> createState() => _SellerDashboardPageState();
}

class _SellerDashboardPageState extends State<SellerDashboardPage> {
  static const Color _accent = Color(0xFFFF7E1E);

  int _selectedTabIndex = 0;
  int _currentNavIndex = 0;
  final List<String> _tabs = ['Active', 'Pending', 'Sold'];

  final List<Car> _cars = [
    const Car(
      id: '1',
      make: 'Honda',
      model: 'Civic',
      year: 2018,
      price: 18500,
      mileage: 42000,
      transmission: 'Automatic',
      fuelType: 'Petrol',
      location: 'San Francisco, CA',
      imageUrl: 'assets/images/hero_car.png',
      isVerified: true,
      listedTime: '2 days ago',
      description: 'Sedan',
    ),
    const Car(
      id: '2',
      make: 'Toyota',
      model: 'Camry',
      year: 2021,
      price: 24900,
      mileage: 15000,
      transmission: 'Automatic',
      fuelType: 'Petrol',
      location: 'Austin, TX',
      imageUrl: 'assets/images/hero_car.png',
      isVerified: true,
      listedTime: '5 days ago',
      description: 'SE',
    ),
    const Car(
      id: '3',
      make: 'Ford',
      model: 'Escape',
      year: 2019,
      price: 16200,
      mileage: 55000,
      transmission: 'Automatic',
      fuelType: 'Petrol',
      location: 'San Jose, CA',
      imageUrl: 'assets/images/hero_car.png',
      isVerified: true,
      listedTime: '1 hour ago',
      description: 'Titanium',
    ),
  ];

  final _currency = NumberFormat.currency(
    locale: 'en_US',
    symbol: '\$',
    decimalDigits: 0,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 980;
          return isDesktop ? _buildDesktopLayout() : _buildMobileLayout();
        },
      ),
      bottomNavigationBar: MediaQuery.of(context).size.width < 980
          ? _buildBottomNavBar()
          : null,
    );
  }

  Widget _buildMobileLayout() {
    return _buildContent(isDesktop: false);
  }

  Widget _buildDesktopLayout() {
    final railIndex = _toRailIndex(_currentNavIndex);

    return Row(
      children: [
        Container(
          width: 104,
          color: Colors.white,
          child: NavigationRail(
            selectedIndex: railIndex,
            onDestinationSelected: (index) {
              setState(() => _currentNavIndex = _fromRailIndex(index));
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
            leading: Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 20),
              child: InkWell(
                onTap: _openAddCar,
                borderRadius: BorderRadius.circular(999),
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: _accent,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add_rounded, color: Colors.white),
                ),
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.grid_view_rounded),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.search_rounded),
                label: Text('Browse'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.chat_bubble_outline_rounded),
                label: Text('Inbox'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person_outline_rounded),
                label: Text('Profile'),
              ),
            ],
          ),
        ),
        const VerticalDivider(width: 1, thickness: 1),
        Expanded(child: _buildContent(isDesktop: true)),
      ],
    );
  }

  Widget _buildContent({required bool isDesktop}) {
    switch (_currentNavIndex) {
      case 0:
        return _buildDashboardContent(isDesktop: isDesktop);
      case 1:
        return _buildComingSoon('Browse');
      case 3:
        return const MessagesTab();
      case 4:
        return const ProfilePage(isSeller: true);
      default:
        return _buildDashboardContent(isDesktop: isDesktop);
    }
  }

  Widget _buildDashboardContent({required bool isDesktop}) {
    final filteredCars = _filteredCars();

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          isDesktop ? 36 : 16,
          isDesktop ? 22 : 12,
          isDesktop ? 36 : 16,
          isDesktop ? 28 : 18,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildTopSummaryCard(),
            const SizedBox(height: 14),
            _buildStatsSection(
              isDesktop: isDesktop,
              filteredCount: filteredCars.length,
            ),
            const SizedBox(height: 16),
            _buildInventorySection(
              isDesktop: isDesktop,
              filteredCars: filteredCars,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFFFF), Color(0xFFFFF4E8)],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  border: Border.all(color: _accent, width: 2),
                  shape: BoxShape.circle,
                ),
                child: const CircleAvatar(
                  radius: 28,
                  backgroundImage: AssetImage('assets/images/avatar.png'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome back, Alex',
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9F8F0),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'VERIFIED SELLER',
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: const Color(0xFF148046),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NotificationsPage(),
                    ),
                  );
                },
                style: IconButton.styleFrom(backgroundColor: Colors.white),
                icon: const Icon(
                  Icons.notifications_none_rounded,
                  color: Color(0xFF7D8AA2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _QuickChip(
                  icon: Icons.visibility_outlined,
                  label: '1,240 views',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _QuickChip(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: '3 unread',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: _openAddCar,
              icon: const Icon(Icons.add_circle_outline_rounded),
              label: Text(
                'Post a New Car',
                style: GoogleFonts.outfit(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _accent,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection({
    required bool isDesktop,
    required int filteredCount,
  }) {
    final cards = [
      const _StatData(
        icon: Icons.remove_red_eye_outlined,
        label: 'Total Views',
        value: '1,240',
        helper: '+12% this week',
        helperColor: Color(0xFF148046),
      ),
      _StatData(
        icon: Icons.directions_car_outlined,
        label: 'Visible Listings',
        value: '$filteredCount',
      ),
      const _StatData(
        icon: Icons.mark_chat_unread_outlined,
        label: 'Unread Messages',
        value: '3',
      ),
    ];

    if (isDesktop) {
      return Row(
        children: [
          for (var i = 0; i < cards.length; i++) ...[
            Expanded(child: _StatCard(data: cards[i])),
            if (i != cards.length - 1) const SizedBox(width: 10),
          ],
        ],
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < cards.length; i++) ...[
            SizedBox(
              width: 132,
              child: _StatCard(data: cards[i], compact: true),
            ),
            if (i != cards.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }

  Widget _buildInventorySection({
    required bool isDesktop,
    required List<Car> filteredCars,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Your Inventory',
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              TextButton(
                onPressed: _openAddCar,
                child: Text(
                  'Add listing',
                  style: GoogleFonts.outfit(
                    color: _accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildTabSelector(),
          const SizedBox(height: 14),
          if (filteredCars.isEmpty)
            _buildEmptyInventoryState()
          else if (isDesktop)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredCars.length,
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 420,
                childAspectRatio: 0.82,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final car = filteredCars[index];
                return _InventoryCard(
                  car: car,
                  status: _statusForCar(car),
                  statusColor: _statusColor(_statusForCar(car)),
                  currency: _currency,
                );
              },
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filteredCars.length,
              separatorBuilder: (_, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final car = filteredCars[index];
                return _InventoryCard(
                  car: car,
                  status: _statusForCar(car),
                  statusColor: _statusColor(_statusForCar(car)),
                  currency: _currency,
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildTabSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF6EFE7),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: List.generate(
          _tabs.length,
          (index) => Expanded(
            child: InkWell(
              onTap: () => setState(() => _selectedTabIndex = index),
              borderRadius: BorderRadius.circular(9),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(
                  color: _selectedTabIndex == index
                      ? Colors.white
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  _tabs[index],
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: _selectedTabIndex == index
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyInventoryState() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 26),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          const Icon(Icons.inbox_rounded, color: Color(0xFFB5A08A), size: 30),
          const SizedBox(height: 8),
          Text(
            'No cars in this tab yet',
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF8A7765),
            ),
          ),
        ],
      ),
    );
  }

  BottomNavigationBar _buildBottomNavBar() {
    return BottomNavigationBar(
      currentIndex: _currentNavIndex,
      onTap: (index) {
        if (index == 2) {
          _openAddCar();
          return;
        }
        setState(() => _currentNavIndex = index);
      },
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: _accent,
      unselectedItemColor: const Color(0xFF8D9AAE),
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.grid_view_rounded),
          label: 'Home',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.search_rounded),
          label: 'Browse',
        ),
        BottomNavigationBarItem(
          icon: Container(
            padding: const EdgeInsets.all(11),
            decoration: const BoxDecoration(
              color: _accent,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.add_rounded, color: Colors.white),
          ),
          label: '',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.chat_bubble_outline_rounded),
          label: 'Inbox',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.person_outline_rounded),
          label: 'Profile',
        ),
      ],
    );
  }

  Widget _buildComingSoon(String label) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.explore_outlined,
            color: Color(0xFF8D9AAE),
            size: 34,
          ),
          const SizedBox(height: 10),
          Text(
            '$label page coming soon',
            style: GoogleFonts.outfit(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF6F7C92),
            ),
          ),
        ],
      ),
    );
  }

  void _openAddCar() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SellerAddCarPage()),
    );
  }

  int? _toRailIndex(int navIndex) {
    if (navIndex == 0) {
      return 0;
    }
    if (navIndex == 1) {
      return 1;
    }
    if (navIndex == 3) {
      return 2;
    }
    if (navIndex == 4) {
      return 3;
    }
    return 0;
  }

  int _fromRailIndex(int railIndex) {
    if (railIndex == 0) {
      return 0;
    }
    if (railIndex == 1) {
      return 1;
    }
    if (railIndex == 2) {
      return 3;
    }
    if (railIndex == 3) {
      return 4;
    }
    return 0;
  }

  String _statusForCar(Car car) {
    final index = _cars.indexWhere((item) => item.id == car.id);
    if (index == 1) {
      return 'REVIEWING';
    }
    if (index == 2) {
      return 'SOLD';
    }
    return 'LIVE';
  }

  Color _statusColor(String status) {
    if (status == 'REVIEWING') {
      return const Color(0xFFFFB020);
    }
    if (status == 'SOLD') {
      return const Color(0xFF6B7280);
    }
    return const Color(0xFF22C55E);
  }

  List<Car> _filteredCars() {
    String target;
    if (_selectedTabIndex == 0) {
      target = 'LIVE';
    } else if (_selectedTabIndex == 1) {
      target = 'REVIEWING';
    } else {
      target = 'SOLD';
    }
    return _cars.where((car) => _statusForCar(car) == target).toList();
  }
}

class _QuickChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 15, color: const Color(0xFF9B5A22)),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatData {
  final IconData icon;
  final String label;
  final String value;
  final String? helper;
  final Color? helperColor;

  const _StatData({
    required this.icon,
    required this.label,
    required this.value,
    this.helper,
    this.helperColor,
  });
}

class _StatCard extends StatelessWidget {
  final _StatData data;
  final bool compact;

  const _StatCard({required this.data, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 10 : 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: compact ? 30 : 38,
            height: compact ? 30 : 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF1E4),
              borderRadius: BorderRadius.circular(compact ? 10 : 12),
            ),
            child: Icon(
              data.icon,
              color: const Color(0xFFFF7E1E),
              size: compact ? 17 : 20,
            ),
          ),
          SizedBox(width: compact ? 8 : 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: compact ? 10 : 12,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  data.value,
                  style: GoogleFonts.outfit(
                    fontSize: compact ? 17 : 20,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (data.helper != null)
                  Text(
                    data.helper!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      fontSize: compact ? 9 : 11,
                      fontWeight: FontWeight.w700,
                      color: data.helperColor ?? const Color(0xFF148046),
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

class _InventoryCard extends StatelessWidget {
  final Car car;
  final String status;
  final Color statusColor;
  final NumberFormat currency;

  const _InventoryCard({
    required this.car,
    required this.status,
    required this.statusColor,
    required this.currency,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.asset(
                  car.imageUrl,
                  height: 170,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
              Positioned(
                left: 10,
                top: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    status,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 10,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
              if (car.isVerified)
                Positioned(
                  right: 10,
                  top: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.verified_rounded,
                          color: Colors.white,
                          size: 13,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Verified',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        car.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      currency.format(car.price),
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFF7E1E),
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${car.description} • ${car.mileage} mi',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${car.location} • ${car.listedTime}',
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF9A8A7A),
                  ),
                ),
                const SizedBox(height: 12),
                if (status == 'REVIEWING')
                  _InfoStatusBanner(
                    text: 'Pending admin verification',
                    color: const Color(0xFFFFF4E5),
                    textColor: const Color(0xFF9A5A16),
                    icon: Icons.hourglass_top_rounded,
                  )
                else if (status == 'SOLD')
                  _InfoStatusBanner(
                    text: 'Marked as sold',
                    color: const Color(0xFFF0F2F5),
                    textColor: const Color(0xFF5F6B7F),
                    icon: Icons.check_circle_rounded,
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.edit_outlined, size: 16),
                          label: const Text('Edit'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.textPrimary,
                            side: const BorderSide(color: Color(0xFFE5E7EB)),
                            textStyle: GoogleFonts.outfit(
                              fontWeight: FontWeight.w700,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.check_circle_outline_rounded,
                            size: 16,
                          ),
                          label: const Text('Mark Sold'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFF1E4),
                            foregroundColor: const Color(0xFF9A5A16),
                            elevation: 0,
                            textStyle: GoogleFonts.outfit(
                              fontWeight: FontWeight.w700,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoStatusBanner extends StatelessWidget {
  final String text;
  final Color color;
  final Color textColor;
  final IconData icon;

  const _InfoStatusBanner({
    required this.text,
    required this.color,
    required this.textColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
