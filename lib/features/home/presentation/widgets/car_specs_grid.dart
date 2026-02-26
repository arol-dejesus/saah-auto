import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:saah_auto/shared/models/car.dart';

class CarSpecsGrid extends StatelessWidget {
  final Car car;

  const CarSpecsGrid({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final numberFormatter = NumberFormat.compact();
    final items = [
      _SpecItemData(
        icon: Icons.speed_rounded,
        label: 'Mileage',
        value: '${numberFormatter.format(car.mileage)} mi',
      ),
      _SpecItemData(
        icon: Icons.settings_rounded,
        label: 'Transmission',
        value: car.transmission,
      ),
      _SpecItemData(
        icon: Icons.local_gas_station_rounded,
        label: 'Fuel Type',
        value: car.fuelType,
      ),
      _SpecItemData(
        icon: Icons.handyman_outlined,
        label: 'Engine',
        value: car.engine,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 360;
        final crossAxisCount = compact ? 1 : 2;
        final childAspectRatio = compact ? 3.4 : 2.9;

        return GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: childAspectRatio,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemBuilder: (context, index) => _buildSpecItem(items[index]),
        );
      },
    );
  }

  Widget _buildSpecItem(_SpecItemData item) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF2F6FD),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(item.icon, color: const Color(0xFF65738D), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.label.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF8A95A8),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1A2640),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.chevron_right_rounded,
            size: 18,
            color: Color(0xFF9AA7BD),
          ),
        ],
      ),
    );
  }
}

class _SpecItemData {
  final IconData icon;
  final String label;
  final String value;

  const _SpecItemData({
    required this.icon,
    required this.label,
    required this.value,
  });
}
