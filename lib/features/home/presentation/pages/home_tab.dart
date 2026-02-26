import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saah_auto/core/constants/app_colors.dart';
import 'package:saah_auto/features/home/presentation/pages/home_map_view_page.dart';
import 'package:saah_auto/features/home/presentation/widgets/car_card.dart';
import 'package:saah_auto/shared/models/car.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  static const List<Car> _cars = [
    Car(
      id: '1',
      make: 'Honda',
      model: 'Civic EX',
      year: 2020,
      price: 18500,
      mileage: 45000,
      transmission: 'Automatic',
      fuelType: 'Petrol',
      location: 'San Francisco, CA',
      imageUrl: 'assets/images/hero_car.png',
      isVerified: true,
      isFavorite: false,
      listedTime: '2 days ago',
    ),
    Car(
      id: '2',
      make: 'Ford',
      model: 'F-150 Lariat',
      year: 2018,
      price: 32000,
      mileage: 80000,
      transmission: 'Automatic',
      fuelType: '4WD',
      location: 'Austin, TX',
      imageUrl: 'assets/images/hero_car.png',
      isVerified: false,
      isFavorite: true,
      listedTime: '5 days ago',
    ),
    Car(
      id: '3',
      make: 'Tesla',
      model: 'Model 3',
      year: 2021,
      price: 35900,
      mileage: 22000,
      transmission: 'Automatic',
      fuelType: 'Electric',
      location: 'San Jose, CA',
      imageUrl: 'assets/images/hero_car.png',
      isVerified: true,
      isFavorite: true,
      listedTime: '1 hour ago',
    ),
    Car(
      id: '4',
      make: 'BMW',
      model: 'M3 Competition',
      year: 2022,
      price: 72000,
      mileage: 5000,
      transmission: 'Automatic',
      fuelType: 'Petrol',
      location: 'Miami, FL',
      imageUrl: 'assets/images/hero_car.png',
      isVerified: true,
      isFavorite: false,
      listedTime: '3 days ago',
    ),
    Car(
      id: '5',
      make: 'Toyota',
      model: 'RAV4 XLE',
      year: 2019,
      price: 24800,
      mileage: 39000,
      transmission: 'Automatic',
      fuelType: 'Hybrid',
      location: 'Dallas, TX',
      imageUrl: 'assets/images/hero_car.png',
      isVerified: true,
      isFavorite: false,
      listedTime: '6 hours ago',
    ),
    Car(
      id: '6',
      make: 'Mercedes',
      model: 'C300',
      year: 2021,
      price: 41900,
      mileage: 18500,
      transmission: 'Automatic',
      fuelType: 'Petrol',
      location: 'Los Angeles, CA',
      imageUrl: 'assets/images/hero_car.png',
      isVerified: true,
      isFavorite: true,
      listedTime: '1 day ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 900;
            final horizontalPadding = isDesktop ? 30.0 : 18.0;

            return Stack(
              children: [
                const Positioned.fill(child: _HomeBackground()),
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1240),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              horizontalPadding,
                              18,
                              horizontalPadding,
                              120,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildHeader(context),
                                const SizedBox(height: 20),
                                _buildHeroCard(isDesktop),
                                const SizedBox(height: 20),
                                _buildSearchBar(),
                                const SizedBox(height: 14),
                                _buildFilters(),
                                const SizedBox(height: 18),
                                _buildStats(isDesktop),
                                const SizedBox(height: 24),
                                _buildListTitle(_cars.length),
                                const SizedBox(height: 14),
                                if (isDesktop)
                                  _buildDesktopCars()
                                else
                                  _buildMobileCars(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  bottom: 24,
                  left: 0,
                  right: 0,
                  child: Center(child: _buildMapButton(context)),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome back',
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: const Color(0xFF6F7B8F),
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              'Alex Johnson',
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF111D34),
              ),
            ),
          ],
        ),
        InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(999),
          child: Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.82),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_rounded,
              size: 22,
              color: Color(0xFF7C4A1D),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard(bool isDesktop) {
    return Container(
      height: isDesktop ? 220 : 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: AssetImage('assets/images/hero_car.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0B1F43).withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              Colors.black.withValues(alpha: 0.72),
              Colors.black.withValues(alpha: 0.12),
            ],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(isDesktop ? 24 : 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Premium Selection',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Find your next dream car in minutes.',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: isDesktop ? 30 : 24,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Verified sellers, clean history, and safer deals.',
                style: GoogleFonts.outfit(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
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
                hintText: 'Search by brand, model, city or price',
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
            child: const Icon(Icons.tune, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: const [
          _FilterChip(label: 'All', isActive: true),
          SizedBox(width: 8),
          _FilterChip(label: 'Under \$20k'),
          SizedBox(width: 8),
          _FilterChip(label: 'SUV'),
          SizedBox(width: 8),
          _FilterChip(label: 'Electric'),
          SizedBox(width: 8),
          _FilterChip(label: 'Automatic'),
          SizedBox(width: 8),
          _FilterChip(label: 'Nearby'),
        ],
      ),
    );
  }

  Widget _buildStats(bool isDesktop) {
    final cards = const [
      _StatCard(label: 'Live listings', value: '2.1k'),
      _StatCard(label: 'Verified sellers', value: '860'),
      _StatCard(label: 'Avg deal time', value: '36h'),
    ];

    if (isDesktop) {
      return Row(
        children: cards
            .map(
              (card) => Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: card == cards.last ? 0 : 10),
                  child: card,
                ),
              ),
            )
            .toList(),
      );
    }

    return Wrap(spacing: 10, runSpacing: 10, children: cards);
  }

  Widget _buildListTitle(int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Fresh picks for you',
              style: GoogleFonts.outfit(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF101C34),
              ),
            ),
            Text(
              '$count vehicles matching your profile',
              style: GoogleFonts.outfit(
                fontSize: 13,
                color: const Color(0xFF6F7B8F),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        Text(
          'See all',
          style: GoogleFonts.outfit(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: const Color(0xFFFF7E1E),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopCars() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth > 1120 ? 3 : 2;
        return GridView.builder(
          itemCount: _cars.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.82,
          ),
          itemBuilder: (context, index) => CarCard(car: _cars[index]),
        );
      },
    );
  }

  Widget _buildMobileCars() {
    return Column(children: _cars.map((car) => CarCard(car: car)).toList());
  }

  Widget _buildMapButton(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => HomeMapViewPage(cars: _cars)),
        );
      },
      icon: const Icon(Icons.map_outlined, color: Colors.white),
      label: Text(
        'Map View',
        style: GoogleFonts.outfit(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF111D34),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}

class _HomeBackground extends StatelessWidget {
  const _HomeBackground();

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

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isActive;

  const _FilterChip({required this.label, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFFFF7E1E)
            : Colors.white.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: GoogleFonts.outfit(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isActive ? Colors.white : const Color(0xFF24314A),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: GoogleFonts.outfit(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF111D34),
            ),
          ),
          Text(
            label,
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: const Color(0xFF6F7B8F),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
