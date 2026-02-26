import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:latlong2/latlong.dart';
import 'package:saah_auto/core/constants/app_colors.dart';
import 'package:saah_auto/features/home/presentation/pages/car_details_page.dart';
import 'package:saah_auto/shared/models/car.dart';

class HomeMapViewPage extends StatefulWidget {
  final List<Car> cars;

  const HomeMapViewPage({super.key, required this.cars});

  @override
  State<HomeMapViewPage> createState() => _HomeMapViewPageState();
}

class _HomeMapViewPageState extends State<HomeMapViewPage> {
  static const double _neighborhoodZoom = 13.2;
  final _mapController = MapController();
  final _currency = NumberFormat.currency(
    locale: 'en_US',
    symbol: '\$',
    decimalDigits: 0,
  );

  late final List<_CarMarkerData> _markers;
  late Car _selectedCar;

  @override
  void initState() {
    super.initState();
    _markers = widget.cars
        .map(
          (car) =>
              _CarMarkerData(car: car, position: _locationLatLng(car.location)),
        )
        .toList();
    _selectedCar = widget.cars.first;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.cars.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Map View')),
        body: const Center(child: Text('No listings available on map.')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text(
          'Map View',
          style: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF121F38),
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
            child: _buildToolbar(),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: FlutterMap(
                  mapController: _mapController,
                  options: MapOptions(
                    initialCenter: _markers.first.position,
                    initialZoom: _neighborhoodZoom,
                    interactionOptions: const InteractionOptions(
                      flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                    ),
                  ),
                  children: [
                    TileLayer(
                      urlTemplate:
                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.saah_auto.app',
                    ),
                    MarkerLayer(
                      markers: _markers
                          .map(
                            (entry) => Marker(
                              point: entry.position,
                              width: entry.car.id == _selectedCar.id ? 92 : 78,
                              height: entry.car.id == _selectedCar.id ? 82 : 70,
                              child: _MapCarMarker(
                                imageUrl: entry.car.imageUrl,
                                isActive: entry.car.id == _selectedCar.id,
                                onTap: () {
                                  setState(() => _selectedCar = entry.car);
                                  _mapController.move(
                                    entry.position,
                                    _neighborhoodZoom,
                                  );
                                },
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const RichAttributionWidget(
                      attributions: [
                        TextSourceAttribution('OpenStreetMap contributors'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
            child: _buildSelectedCarCard(context),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbar() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 420;
        return Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _InfoPill(
                      icon: Icons.pin_drop_outlined,
                      label: '${widget.cars.length} listings',
                    ),
                    if (!compact) ...[
                      const SizedBox(width: 8),
                      const _InfoPill(
                        icon: Icons.verified_outlined,
                        label: 'Verified dealers',
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip: 'Center selected listing',
              onPressed: () {
                final selectedMarker = _markers.firstWhere(
                  (entry) => entry.car.id == _selectedCar.id,
                  orElse: () => _markers.first,
                );
                _mapController.move(selectedMarker.position, _neighborhoodZoom);
              },
              style: IconButton.styleFrom(backgroundColor: Colors.white),
              icon: const Icon(
                Icons.my_location_rounded,
                color: Color(0xFF7A879D),
              ),
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  _selectedCar.location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF7A879D),
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSelectedCarCard(BuildContext context) {
    final car = _selectedCar;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CarDetailsPage(car: car)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  car.imageUrl,
                  width: 98,
                  height: 74,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      car.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF101D36),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      car.location,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: const Color(0xFF7D8AA0),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          _currency.format(car.price),
                          style: GoogleFonts.outfit(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFFFF7E1E),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF1E4),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'Details',
                            style: GoogleFonts.outfit(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: const Color(0xFFB95B17),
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
        ),
      ),
    );
  }

  LatLng _locationLatLng(String location) {
    final key = _normalizeLocationKey(location);
    const precise = <String, LatLng>{
      'san francisco,ca': LatLng(37.7749295, -122.4194155),
      'san jose,ca': LatLng(37.334789, -121.888138),
      'los angeles,ca': LatLng(34.052235, -118.243683),
      'austin,tx': LatLng(30.267153, -97.743057),
      'dallas,tx': LatLng(32.776271, -96.796856),
      'miami,fl': LatLng(25.761681, -80.191788),
    };
    if (precise.containsKey(key)) {
      return precise[key]!;
    }

    final city = key.split(',').first;
    const cityFallback = <String, LatLng>{
      'san francisco': LatLng(37.7749295, -122.4194155),
      'san jose': LatLng(37.334789, -121.888138),
      'los angeles': LatLng(34.052235, -118.243683),
      'austin': LatLng(30.267153, -97.743057),
      'dallas': LatLng(32.776271, -96.796856),
      'miami': LatLng(25.761681, -80.191788),
    };
    return cityFallback[city] ?? const LatLng(39.8283, -98.5795);
  }

  String _normalizeLocationKey(String location) {
    final parts = location.split(',');
    final city = parts.isNotEmpty
        ? parts.first.trim().toLowerCase()
        : location.trim().toLowerCase();
    final state = parts.length > 1
        ? parts[1].trim().toLowerCase().replaceAll('.', '')
        : '';
    return state.isEmpty ? city : '$city,$state';
  }
}

class _CarMarkerData {
  final Car car;
  final LatLng position;

  const _CarMarkerData({required this.car, required this.position});
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF9B5A22), size: 15),
          const SizedBox(width: 5),
          Text(
            label,
            style: GoogleFonts.outfit(
              color: const Color(0xFF6E7B91),
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _MapCarMarker extends StatelessWidget {
  final String imageUrl;
  final bool isActive;
  final VoidCallback onTap;

  const _MapCarMarker({
    required this.imageUrl,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: isActive ? const Color(0xFFFF7E1E) : Colors.white,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.18),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                imageUrl,
                width: isActive ? 82 : 68,
                height: isActive ? 58 : 46,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: isActive
                  ? const Color(0xFFFF7E1E)
                  : const Color(0xFF111D34),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}
