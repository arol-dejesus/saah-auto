import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:saah_auto/core/constants/app_colors.dart';
import 'package:saah_auto/features/home/presentation/widgets/car_specs_grid.dart';
import 'package:saah_auto/shared/models/car.dart';

class CarDetailsPage extends StatefulWidget {
  final Car car;

  const CarDetailsPage({super.key, required this.car});

  @override
  State<CarDetailsPage> createState() => _CarDetailsPageState();
}

class _CarDetailsPageState extends State<CarDetailsPage> {
  int _selectedImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final gallery = _galleryImages(widget.car);
    if (_selectedImageIndex >= gallery.length) {
      _selectedImageIndex = 0;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 1000) {
            return _DesktopLayout(
              car: widget.car,
              gallery: gallery,
              selectedImageIndex: _selectedImageIndex,
              onImageSelected: (index) {
                setState(() => _selectedImageIndex = index);
              },
            );
          }
          return _MobileLayout(
            car: widget.car,
            gallery: gallery,
            selectedImageIndex: _selectedImageIndex,
            onImageSelected: (index) {
              setState(() => _selectedImageIndex = index);
            },
          );
        },
      ),
    );
  }
}

class _MobileLayout extends StatelessWidget {
  final Car car;
  final List<String> gallery;
  final int selectedImageIndex;
  final ValueChanged<int> onImageSelected;

  const _MobileLayout({
    required this.car,
    required this.gallery,
    required this.selectedImageIndex,
    required this.onImageSelected,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$',
      decimalDigits: 0,
    );
    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 340,
              pinned: true,
              stretch: true,
              backgroundColor: AppColors.background,
              leadingWidth: 56,
              leading: Padding(
                padding: const EdgeInsets.only(left: 8, top: 6),
                child: _RoundActionButton(
                  icon: Icons.arrow_back_rounded,
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              actions: [
                _RoundActionButton(
                  icon: car.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  iconColor: car.isFavorite
                      ? const Color(0xFFFF4B4B)
                      : Colors.white,
                  onPressed: () {},
                ),
                const SizedBox(width: 8),
                _RoundActionButton(
                  icon: Icons.share_outlined,
                  onPressed: () {},
                ),
                const SizedBox(width: 10),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: _HeroImage(
                  imageUrl: gallery[selectedImageIndex],
                  imageCount: gallery.length,
                  title: car.title,
                  priceLabel: currencyFormatter.format(car.price),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),
                child: _DetailsContent(
                  car: car,
                  currencyFormatter: currencyFormatter,
                  gallery: gallery,
                  selectedImageIndex: selectedImageIndex,
                  onImageSelected: onImageSelected,
                ),
              ),
            ),
          ],
        ),
        Positioned(left: 0, right: 0, bottom: 0, child: _BottomActionBar()),
      ],
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  final Car car;
  final List<String> gallery;
  final int selectedImageIndex;
  final ValueChanged<int> onImageSelected;

  const _DesktopLayout({
    required this.car,
    required this.gallery,
    required this.selectedImageIndex,
    required this.onImageSelected,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormatter = NumberFormat.currency(
      locale: 'en_US',
      symbol: '\$',
      decimalDigits: 0,
    );
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1280),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 11,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _DesktopBackButton(
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(height: 14),
                      AspectRatio(
                        aspectRatio: 16 / 10,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: _HeroImage(
                            imageUrl: gallery[selectedImageIndex],
                            imageCount: gallery.length,
                            title: car.title,
                            priceLabel: currencyFormatter.format(car.price),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _GalleryRow(
                        gallery: gallery,
                        selectedIndex: selectedImageIndex,
                        onImageSelected: onImageSelected,
                      ),
                      const SizedBox(height: 18),
                      _LocationCard(location: car.location),
                    ],
                  ),
                ),
                const SizedBox(width: 28),
                Expanded(
                  flex: 10,
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _DetailsContent(
                          car: car,
                          currencyFormatter: currencyFormatter,
                          gallery: gallery,
                          selectedImageIndex: selectedImageIndex,
                          onImageSelected: onImageSelected,
                          hideLocation: true,
                        ),
                        const SizedBox(height: 22),
                        const _BottomActionBar(isDesktop: true),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroImage extends StatelessWidget {
  final String imageUrl;
  final int imageCount;
  final String title;
  final String priceLabel;

  const _HeroImage({
    required this.imageUrl,
    required this.imageCount,
    required this.title,
    required this.priceLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(imageUrl, fit: BoxFit.cover),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                Colors.black.withValues(alpha: 0.78),
                Colors.black.withValues(alpha: 0.14),
              ],
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      priceLabel,
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFB379),
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '1/$imageCount',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DetailsContent extends StatelessWidget {
  final Car car;
  final NumberFormat currencyFormatter;
  final List<String> gallery;
  final int selectedImageIndex;
  final ValueChanged<int> onImageSelected;
  final bool hideLocation;

  const _DetailsContent({
    required this.car,
    required this.currencyFormatter,
    required this.gallery,
    required this.selectedImageIndex,
    required this.onImageSelected,
    this.hideLocation = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PriceHeader(car: car, currencyFormatter: currencyFormatter),
        const SizedBox(height: 14),
        _GalleryRow(
          gallery: gallery,
          selectedIndex: selectedImageIndex,
          onImageSelected: onImageSelected,
        ),
        const SizedBox(height: 16),
        _TrustBanner(car: car),
        const SizedBox(height: 24),
        _SectionTitle(title: 'Specifications'),
        const SizedBox(height: 12),
        CarSpecsGrid(car: car),
        const SizedBox(height: 24),
        _SectionTitle(title: 'Description'),
        const SizedBox(height: 10),
        Text(
          car.description.isEmpty
              ? 'Well maintained, single owner, winter tires included. This ${car.make} ${car.model} has been serviced regularly and is ready for immediate delivery.'
              : car.description,
          style: GoogleFonts.outfit(
            color: const Color(0xFF5E6C84),
            fontSize: 15,
            height: 1.6,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 24),
        _SectionTitle(title: 'Seller'),
        const SizedBox(height: 12),
        _SellerCard(car: car),
        if (!hideLocation) ...[
          const SizedBox(height: 24),
          _SectionTitle(title: 'Location'),
          const SizedBox(height: 12),
          _LocationCard(location: car.location),
        ],
      ],
    );
  }
}

class _PriceHeader extends StatelessWidget {
  final Car car;
  final NumberFormat currencyFormatter;

  const _PriceHeader({required this.car, required this.currencyFormatter});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  car.title,
                  style: GoogleFonts.outfit(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F1C33),
                    height: 1.1,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F5E9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  car.condition.toUpperCase(),
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF2E7D32),
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            currencyFormatter.format(car.price),
            style: GoogleFonts.outfit(
              fontSize: 34,
              fontWeight: FontWeight.w800,
              color: const Color(0xFFFF7E1E),
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              _MetaPill(
                icon: Icons.schedule_rounded,
                text: 'Posted ${car.listedTime}',
              ),
              _MetaPill(icon: Icons.location_on_outlined, text: car.location),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MetaPill({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F6FB),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFF6F7B8F)),
          const SizedBox(width: 5),
          Text(
            text,
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: const Color(0xFF5E6C84),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustBanner extends StatelessWidget {
  final Car car;

  const _TrustBanner({required this.car});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4E8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.verified_user_rounded, color: Color(0xFFFF7E1E)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              car.isVerified
                  ? 'This listing has verified documents and seller profile.'
                  : 'Seller verification is in progress. Ask for full records in chat.',
              style: GoogleFonts.outfit(
                fontSize: 13,
                color: const Color(0xFF7C4A1D),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: 19,
        fontWeight: FontWeight.w800,
        color: const Color(0xFF111D34),
      ),
    );
  }
}

class _GalleryRow extends StatelessWidget {
  final List<String> gallery;
  final int selectedIndex;
  final ValueChanged<int> onImageSelected;

  const _GalleryRow({
    required this.gallery,
    required this.selectedIndex,
    required this.onImageSelected,
  });

  @override
  Widget build(BuildContext context) {
    final thumbs = gallery.take(5).toList();
    return SizedBox(
      height: 64,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: thumbs.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onImageSelected(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 84,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFFFF7E1E)
                      : Colors.transparent,
                  width: 2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(thumbs[index], fit: BoxFit.cover),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SellerCard extends StatelessWidget {
  final Car car;

  const _SellerCard({required this.car});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: const Color(0xFFFFE4CC),
            child: const Icon(
              Icons.person_rounded,
              size: 24,
              color: Color(0xFF7C4A1D),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        car.seller.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF0F1C33),
                        ),
                      ),
                    ),
                    if (car.seller.isVerified) ...[
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.verified_rounded,
                        size: 16,
                        color: Color(0xFFFF7E1E),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${car.seller.rating} (${car.seller.reviewCount} reviews)',
                  style: GoogleFonts.outfit(
                    fontSize: 13,
                    color: const Color(0xFF6F7B8F),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFF8795AD)),
        ],
      ),
    );
  }
}

class _LocationCard extends StatelessWidget {
  final String location;

  const _LocationCard({required this.location});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: AssetImage('assets/images/hero_car.png'),
          fit: BoxFit.cover,
          opacity: 0.4,
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.black.withValues(alpha: 0.2),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.location_on_rounded,
                color: Color(0xFFFF7E1E),
                size: 38,
              ),
              const SizedBox(height: 6),
              Text(
                location,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomActionBar extends StatelessWidget {
  final bool isDesktop;

  const _BottomActionBar({this.isDesktop = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: isDesktop ? BorderRadius.circular(16) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
              label: Text(
                'Chat',
                style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF1A1A1A),
                side: const BorderSide(color: Color(0xFFDDE4F2)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF7E1E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Make an Offer',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundActionButton extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final VoidCallback onPressed;

  const _RoundActionButton({
    required this.icon,
    required this.onPressed,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, color: iconColor),
      style: IconButton.styleFrom(
        backgroundColor: Colors.black.withValues(alpha: 0.36),
      ),
    );
  }
}

class _DesktopBackButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _DesktopBackButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.arrow_back_rounded, size: 18),
      label: Text(
        'Back',
        style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
      ),
      style: TextButton.styleFrom(
        foregroundColor: const Color(0xFF142241),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
    );
  }
}

List<String> _galleryImages(Car car) {
  final images = <String>[car.imageUrl, ...car.images];
  final deduped = <String>{...images.where((img) => img.trim().isNotEmpty)};
  return deduped.isEmpty ? [car.imageUrl] : deduped.toList();
}
