import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saah_auto/core/constants/app_colors.dart';
import 'package:saah_auto/features/auth/presentation/pages/login_page.dart';
import 'package:saah_auto/features/auth/presentation/pages/register_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});
  static const double _desktopBreakpoint = 980;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= _desktopBreakpoint;
        return Scaffold(
          backgroundColor: AppColors.background,
          body: Stack(
            children: [
              const Positioned.fill(child: _AmbientBackground()),
              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1240),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isDesktop ? 40 : 20,
                        vertical: isDesktop ? 28 : 16,
                      ),
                      child: isDesktop
                          ? _buildDesktopLayout(context)
                          : _buildMobileLayout(context, constraints),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 10,
          child: _buildHeroPanel(isDesktop: true)
              .animate()
              .fadeIn(duration: 700.ms)
              .scale(
                begin: const Offset(1.03, 1.03),
                end: const Offset(1, 1),
                duration: 900.ms,
                curve: Curves.easeOut,
              ),
        ),
        const SizedBox(width: 40),

        Expanded(
          flex: 9,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBrand(alignment: Alignment.centerLeft)
                    .animate()
                    .fadeIn(delay: 100.ms, duration: 400.ms)
                    .slideX(begin: -0.08, end: 0),
                const SizedBox(height: 28),
                _buildTextSection(isDesktop: true)
                    .animate()
                    .fadeIn(delay: 220.ms, duration: 500.ms)
                    .slideY(begin: 0.15, end: 0, curve: Curves.easeOutQuad),
                const SizedBox(height: 22),
                _buildTrustPills()
                    .animate()
                    .fadeIn(delay: 320.ms, duration: 500.ms)
                    .slideY(begin: 0.1, end: 0),
                const SizedBox(height: 24),
                _buildFeatureCards(context, isDesktop: true)
                    .animate()
                    .fadeIn(delay: 420.ms, duration: 500.ms)
                    .slideY(begin: 0.1, end: 0),
                const SizedBox(height: 30),
                _buildButtons(context, isDesktop: true)
                    .animate()
                    .fadeIn(delay: 560.ms, duration: 500.ms)
                    .slideY(begin: 0.1, end: 0),
                const SizedBox(height: 24),
                _buildFooter(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context, BoxConstraints constraints) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: constraints.maxHeight - 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildBrand(
              alignment: Alignment.center,
            ).animate().fadeIn(duration: 400.ms),
            const SizedBox(height: 20),
            SizedBox(
              height: 280,
              child: _buildHeroPanel(isDesktop: false)
                  .animate()
                  .fadeIn(delay: 120.ms, duration: 500.ms)
                  .scale(
                    begin: const Offset(1.02, 1.02),
                    end: const Offset(1, 1),
                    curve: Curves.easeOut,
                  ),
            ),
            const SizedBox(height: 24),
            _buildTextSection(isDesktop: false)
                .animate()
                .fadeIn(delay: 220.ms, duration: 500.ms)
                .slideY(begin: 0.12, end: 0),
            const SizedBox(height: 20),
            _buildTrustPills().animate().fadeIn(
              delay: 320.ms,
              duration: 500.ms,
            ),
            const SizedBox(height: 22),
            _buildFeatureCards(
              context,
              isDesktop: false,
            ).animate().fadeIn(delay: 420.ms, duration: 500.ms),
            const SizedBox(height: 26),
            _buildButtons(context, isDesktop: false)
                .animate()
                .fadeIn(delay: 520.ms, duration: 500.ms)
                .slideY(begin: 0.1, end: 0),
            const SizedBox(height: 20),
            _buildFooter(),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroPanel({required bool isDesktop}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(isDesktop ? 36 : 28),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/hero_car.png', fit: BoxFit.cover),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.72),
                  Colors.black.withValues(alpha: 0.15),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(isDesktop ? 28 : 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Trusted by 10,000+ drivers',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Everything you need to buy or sell with confidence.',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: isDesktop ? 30 : 24,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBrand({required Alignment alignment}) {
    return Align(
      alignment: alignment,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE3E9F2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.directions_car_filled_rounded, size: 18),
            const SizedBox(width: 8),
            Text(
              'SAAH AUTO',
              style: GoogleFonts.outfit(
                color: const Color(0xFF0D1B33),
                fontWeight: FontWeight.w700,
                letterSpacing: 1.1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextSection({required bool isDesktop}) {
    return Column(
      crossAxisAlignment: isDesktop
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.center,
      children: [
        Text(
          'Buy, sell and drive smarter.',
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: isDesktop ? 54 : 38,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0C1830),
            height: 1.06,
            letterSpacing: -0.8,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Discover verified listings, secure payments, and instant chat with sellers in one streamlined experience.',
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: isDesktop ? 18 : 16,
            color: const Color(0xFF526079),
            height: 1.45,
          ),
        ),
      ],
    );
  }

  Widget _buildTrustPills() {
    final items = [
      ('98%', 'Satisfaction'),
      ('24/7', 'Live support'),
      ('0%', 'Hidden fees'),
    ];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items
          .map(
            (item) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFE3E9F2)),
              ),
              child: RichText(
                text: TextSpan(
                  style: GoogleFonts.outfit(color: const Color(0xFF13213C)),
                  children: [
                    TextSpan(
                      text: '${item.$1} ',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    TextSpan(
                      text: item.$2,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildFeatureCards(BuildContext context, {required bool isDesktop}) {
    const cards = [
      _FeatureData(
        icon: Icons.verified_user_rounded,
        title: 'VERIFIED',
        subtitle: 'Trusted listings only',
      ),
      _FeatureData(
        icon: Icons.shield_rounded,
        title: 'SECURE',
        subtitle: 'Protected payments',
      ),
      _FeatureData(
        icon: Icons.bolt_rounded,
        title: 'FAST',
        subtitle: 'List in minutes',
      ),
    ];

    return Row(
      children: cards
          .asMap()
          .entries
          .map(
            (entry) => Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: entry.key == cards.length - 1 ? 0 : 8,
                ),
                child: _FeatureCard(
                  data: entry.value,
                  compact: !isDesktop,
                  minHeight: isDesktop ? 132 : 118,
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildButtons(BuildContext context, {required bool isDesktop}) {
    final primary = SizedBox(
      height: 56,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const RegisterPage()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF7E1E),
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: const Color(0xFFFF7E1E).withValues(alpha: 0.35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          'Create Account',
          style: GoogleFonts.outfit(fontSize: 17, fontWeight: FontWeight.w700),
        ),
      ),
    );

    final secondary = SizedBox(
      height: 56,
      child: OutlinedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const LoginPage()),
          );
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF111D34),
          side: const BorderSide(color: Color(0xFFCFD8E7)),
          backgroundColor: Colors.white.withValues(alpha: 0.9),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          'Log In',
          style: GoogleFonts.outfit(fontSize: 17, fontWeight: FontWeight.w700),
        ),
      ),
    );

    if (isDesktop) {
      return Row(
        children: [
          Expanded(child: primary),
          const SizedBox(width: 12),
          Expanded(child: secondary),
        ],
      );
    }

    return Column(
      children: [
        SizedBox(width: double.infinity, child: primary),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: secondary),
      ],
    );
  }

  Widget _buildFooter() {
    return Center(
      child: Text(
        'By continuing, you agree to our Terms of Service.',
        textAlign: TextAlign.center,
        style: GoogleFonts.outfit(
          fontSize: 12,
          color: const Color(0xFF71809B),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _AmbientBackground extends StatelessWidget {
  const _AmbientBackground();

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
                const Color(0xFFEDF3FB),
                AppColors.background,
                const Color(0xFFFFF4EA),
              ],
              stops: const [0, 0.55, 1],
            ),
          ),
          child: const SizedBox.expand(),
        ),
        Positioned(
          top: -100,
          right: -90,
          child: _GlowCircle(
            size: 280,
            color: AppColors.primary.withValues(alpha: 0.10),
          ),
        ),
        Positioned(
          bottom: -120,
          left: -80,
          child: _GlowCircle(
            size: 320,
            color: const Color(0xFFFF7E1E).withValues(alpha: 0.12),
          ),
        ),
      ],
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final double size;
  final Color color;

  const _GlowCircle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}

class _FeatureData {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureData({
    required this.icon,
    required this.title,
    required this.subtitle,
  });
}

class _FeatureCard extends StatelessWidget {
  final _FeatureData data;
  final bool compact;
  final double minHeight;

  const _FeatureCard({
    required this.data,
    this.compact = false,
    this.minHeight = 118,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: minHeight),
      padding: EdgeInsets.symmetric(
        vertical: compact ? 12 : 18,
        horizontal: compact ? 10 : 14,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(compact ? 14 : 18),
        border: Border.all(color: const Color(0xFFDEE6F3)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A1B3B).withValues(alpha: 0.04),
            blurRadius: compact ? 8 : 12,
            offset: Offset(0, compact ? 2 : 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: compact ? 28 : 36,
            height: compact ? 28 : 36,
            decoration: BoxDecoration(
              color: const Color(0xFFFF7E1E).withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(compact ? 8 : 10),
            ),
            child: Icon(
              data.icon,
              color: const Color(0xFFFF7E1E),
              size: compact ? 16 : 21,
            ),
          ),
          SizedBox(height: compact ? 8 : 12),
          Text(
            data.title,
            style: GoogleFonts.outfit(
              fontSize: compact ? 9 : 11,
              fontWeight: FontWeight.w800,
              letterSpacing: compact ? 0.8 : 1.1,
              color: const Color(0xFF13213C),
            ),
          ),
          SizedBox(height: compact ? 2 : 4),
          Text(
            data.subtitle,
            maxLines: compact ? 2 : null,
            overflow: compact ? TextOverflow.ellipsis : null,
            style: GoogleFonts.outfit(
              fontSize: compact ? 10 : 12,
              color: const Color(0xFF62708A),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
