import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saah_auto/core/constants/app_colors.dart';
import 'package:saah_auto/features/admin/presentation/pages/admin_dashboard_page.dart';
import 'package:saah_auto/features/auth/presentation/pages/register_page.dart';
import 'package:saah_auto/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:saah_auto/features/home/presentation/pages/dashboard_page.dart';
import 'package:saah_auto/features/seller/presentation/pages/seller_dashboard_page.dart';

class LoginPage extends StatefulWidget {
  final bool shouldAnimate;

  const LoginPage({super.key, this.shouldAnimate = true});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const double _desktopBreakpoint = 980;
  bool isBuyer = true;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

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
                    constraints: const BoxConstraints(maxWidth: 1260),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isDesktop ? 32 : 16,
                        vertical: isDesktop ? 24 : 12,
                      ),
                      child: isDesktop
                          ? _buildDesktopLayout(context)
                          : _buildMobileLayout(context),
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
          flex: 11,
          child: _animate(
            _buildHeroPanel(context, isDesktop: true),
            beginY: 0,
            delay: 0.ms,
          ),
        ),
        const SizedBox(width: 32),
        Expanded(
          flex: 10,
          child: Align(
            alignment: Alignment.center,
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: _animate(
                  _buildFormCard(context, isDesktop: true),
                  delay: 120.ms,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 220,
            child: _animate(
              _buildHeroPanel(context, isDesktop: false),
              beginY: 0,
              delay: 0.ms,
            ),
          ),
          const SizedBox(height: 16),
          _animate(_buildFormCard(context, isDesktop: false), delay: 80.ms),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildHeroPanel(BuildContext context, {required bool isDesktop}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(isDesktop ? 34 : 24),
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
                  Colors.black.withValues(alpha: 0.78),
                  Colors.black.withValues(alpha: 0.18),
                ],
              ),
            ),
          ),
          Positioned(
            top: 14,
            left: 14,
            child: IconButton(
              onPressed: () => Navigator.pop(context),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.2),
              ),
              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
            ),
          ),
          Positioned(
            left: isDesktop ? 26 : 18,
            right: isDesktop ? 26 : 18,
            bottom: isDesktop ? 28 : 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Fast and secure access',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Log in and continue where you left off.',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: isDesktop ? 30 : 21,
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

  Widget _buildFormCard(BuildContext context, {required bool isDesktop}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 8 : 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildHeaderSection(),
          const SizedBox(height: 20),
          _buildAuthSwitcher(context),
          const SizedBox(height: 20),
          _buildRoleSelector(),
          const SizedBox(height: 20),
          _buildFormBody(context),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'WELCOME BACK',
          style: GoogleFonts.outfit(
            color: const Color(0xFF20488A),
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Log In',
          style: GoogleFonts.outfit(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0D1C36),
            height: 1.05,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Access your account and manage your listings.',
          style: GoogleFonts.outfit(
            fontSize: 15,
            color: const Color(0xFF5A6982),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildAuthSwitcher(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildAuthOption(title: 'Log In', isActive: true),
        _buildAuthOption(
          title: 'Sign Up',
          isActive: false,
          onTap: () {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (routeContext, animation, secondaryAnimation) =>
                    const RegisterPage(shouldAnimate: false),
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildAuthOption({
    required String title,
    required bool isActive,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          children: [
            Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: isActive
                    ? const Color(0xFF131F37)
                    : const Color(0xFF6E7B92),
              ),
            ),
            const SizedBox(height: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 2,
              width: 62,
              color: isActive ? const Color(0xFFFF7E1E) : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoleSelector() {
    return Row(
      children: [
        Expanded(
          child: _buildRoleCard(
            title: 'I want to Buy',
            icon: Icons.shopping_bag,
            isSelected: isBuyer,
            onTap: () => setState(() => isBuyer = true),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildRoleCard(
            title: 'I want to Sell',
            icon: Icons.sell,
            isSelected: !isBuyer,
            onTap: () => setState(() => isBuyer = false),
          ),
        ),
      ],
    );
  }

  Widget _buildRoleCard({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFF4E8) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFF7E1E)
                : const Color(0xFFEEEEEE),
            width: 2,
          ),
        ),
        child: Column(
          children: [
            if (isSelected)
              const Align(
                alignment: Alignment.topRight,
                child: Icon(
                  Icons.check_circle,
                  color: Color(0xFFFF7E1E),
                  size: 20,
                ),
              )
            else
              const Align(
                alignment: Alignment.topRight,
                child: SizedBox(height: 20, width: 20),
              ),
            Icon(
              icon,
              size: 32,
              color: isSelected ? const Color(0xFFFF7E1E) : Colors.grey[400],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: const Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildLabel('EMAIL ADDRESS'),
        const SizedBox(height: 8),
        CustomTextField(
          controller: _emailController,
          hintText: 'name@example.com',
          prefixIcon: Icons.email_outlined,
        ),
        const SizedBox(height: 16),
        _buildLabel('PASSWORD'),
        const SizedBox(height: 8),
        CustomTextField(
          controller: _passwordController,
          hintText: '••••••••',
          prefixIcon: Icons.lock_outline_rounded,
          isPassword: true,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {},
            child: Text(
              'Forgot password?',
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFFF7E1E),
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        _buildPrimaryButton(
          text: 'Log In',
          icon: Icons.login_rounded,
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => isBuyer
                    ? const DashboardPage()
                    : const SellerDashboardPage(),
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const Expanded(child: Divider(color: Color(0xFFDCE4F2))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'or continue with',
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF7A879E),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Expanded(child: Divider(color: Color(0xFFDCE4F2))),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _buildSocialButton(
                text: 'Google',
                icon: Icons.g_mobiledata_rounded,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildSocialButton(
                text: 'Apple',
                icon: Icons.apple_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AdminDashboardPage()),
            );
          },
          child: Text(
            'Admin Portal',
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFFF7E1E),
            ),
          ),
        ),
        _buildPolicyText(
          'By logging in, you agree to our Terms of Service and Privacy Policy.',
        ),
      ],
    );
  }

  Widget _buildPrimaryButton({
    required String text,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 56,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF7E1E),
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: const Color(0xFFFF7E1E).withValues(alpha: 0.35),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 8),
            Icon(icon, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.outfit(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF6E7C93),
        letterSpacing: 1.0,
      ),
    );
  }

  Widget _buildSocialButton({required String text, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: const Color(0xFF141F35)),
          const SizedBox(width: 6),
          Text(
            text,
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF141F35),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPolicyText(String text) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: GoogleFonts.outfit(
        fontSize: 12,
        color: const Color(0xFF7887A0),
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _animate(
    Widget child, {
    Duration delay = Duration.zero,
    double beginY = 0.08,
  }) {
    if (!widget.shouldAnimate) {
      return child;
    }
    return child
        .animate()
        .fadeIn(delay: delay, duration: 460.ms)
        .slideY(begin: beginY, end: 0, curve: Curves.easeOutCubic);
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
                const Color(0xFFFFF5EC),
              ],
              stops: const [0, 0.55, 1],
            ),
          ),
          child: const SizedBox.expand(),
        ),
        Positioned(
          top: -100,
          right: -80,
          child: _GlowBubble(
            size: 280,
            color: AppColors.primary.withValues(alpha: 0.1),
          ),
        ),
        Positioned(
          bottom: -130,
          left: -90,
          child: _GlowBubble(
            size: 320,
            color: const Color(0xFFFF7E1E).withValues(alpha: 0.12),
          ),
        ),
      ],
    );
  }
}

class _GlowBubble extends StatelessWidget {
  final double size;
  final Color color;

  const _GlowBubble({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
