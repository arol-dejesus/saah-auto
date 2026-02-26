import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saah_auto/core/constants/app_colors.dart';
import 'package:saah_auto/features/auth/presentation/pages/login_page.dart';
import 'package:saah_auto/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:saah_auto/features/auth/presentation/pages/otp_verification_page.dart';

class RegisterPage extends StatefulWidget {
  final bool shouldAnimate;

  const RegisterPage({super.key, this.shouldAnimate = true});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  static const double _desktopBreakpoint = 980;
  bool isBuyer = true;

  final _buyerFullNameController = TextEditingController();
  final _buyerPhoneController = TextEditingController();
  final _buyerEmailController = TextEditingController();
  final _buyerAddressController = TextEditingController();
  String _selectedBuyerCountryCode = '+1';

  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _sellerEmailController = TextEditingController();
  final _addressController = TextEditingController();
  String _selectedCountryCode = '+1';

  @override
  void dispose() {
    _buyerFullNameController.dispose();
    _buyerPhoneController.dispose();
    _buyerEmailController.dispose();
    _buyerAddressController.dispose();
    _fullNameController.dispose();
    _phoneController.dispose();
    _sellerEmailController.dispose();
    _addressController.dispose();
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
                    'Secure onboarding',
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
                  'Create your account and start trading with confidence.',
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
          _buildFormSection(context),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SAAH AUTO',
          style: GoogleFonts.outfit(
            color: const Color(0xFFBF5A14),
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Create Account',
          style: GoogleFonts.outfit(
            fontSize: 34,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF0D1C36),
            height: 1.05,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Choose your role and complete your details.',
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
        _buildAuthOption(
          title: 'Log In',
          isActive: false,
          onTap: () {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (routeContext, animation, secondaryAnimation) =>
                    const LoginPage(shouldAnimate: false),
                transitionDuration: Duration.zero,
                reverseTransitionDuration: Duration.zero,
              ),
            );
          },
        ),
        _buildAuthOption(title: 'Sign Up', isActive: true),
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

  Widget _buildFormSection(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: isBuyer ? _buildBuyerForm(context) : _buildSellerForm(context),
    );
  }

  Widget _buildBuyerForm(BuildContext context) {
    return Column(
      key: const ValueKey('buyer-form'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildLabel('FULL NAME'),
        const SizedBox(height: 8),
        CustomTextField(
          controller: _buyerFullNameController,
          hintText: 'e.g. John Doe',
          prefixIcon: Icons.person_outline_rounded,
        ),
        const SizedBox(height: 16),
        _buildLabel('PHONE NUMBER'),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              width: 92,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFF7FAFF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedBuyerCountryCode,
                  borderRadius: BorderRadius.circular(12),
                  items: ['+1', '+33', '+44', '+221']
                      .map(
                        (code) => DropdownMenuItem(
                          value: code,
                          child: Text(
                            code,
                            style: GoogleFonts.outfit(
                              color: const Color(0xFF1A2741),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedBuyerCountryCode = value);
                    }
                  },
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: CustomTextField(
                controller: _buyerPhoneController,
                hintText: '555-0123',
                prefixIcon: Icons.phone_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildLabel('EMAIL ADDRESS'),
        const SizedBox(height: 8),
        CustomTextField(
          controller: _buyerEmailController,
          hintText: 'john@example.com',
          prefixIcon: Icons.email_outlined,
        ),
        const SizedBox(height: 16),
        _buildLabel('RESIDENTIAL ADDRESS'),
        const SizedBox(height: 8),
        CustomTextField(
          controller: _buyerAddressController,
          hintText: 'Street, City, Zip Code',
          prefixIcon: Icons.location_on_outlined,
        ),
        const SizedBox(height: 24),
        _buildPrimaryButton(
          text: 'Create Account',
          icon: Icons.person_add_alt_rounded,
          onPressed: () {
            // Simulated Success - Goto OTP
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => OtpVerificationPage(
                  email: _buyerEmailController.text.isNotEmpty
                      ? _buyerEmailController.text
                      : 'client@example.com',
                  onSuccess: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginPage(shouldAnimate: true),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        _buildPolicyText(
          'By registering, you agree to our Terms of Service and Privacy Policy.',
        ),
      ],
    );
  }

  Widget _buildSellerForm(BuildContext context) {
    return Column(
      key: const ValueKey('seller-form'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            const Icon(
              Icons.verified_user_outlined,
              color: Color(0xFFFF7E1E),
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Identity verification is required before listing vehicles.',
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF7C4A1D),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildLabel('FULL NAME'),
        const SizedBox(height: 8),
        CustomTextField(
          controller: _fullNameController,
          hintText: 'e.g. John Doe',
          prefixIcon: Icons.person_outline_rounded,
        ),
        const SizedBox(height: 16),
        _buildLabel('PHONE NUMBER'),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              width: 92,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFF7FAFF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedCountryCode,
                  borderRadius: BorderRadius.circular(12),
                  items: ['+1', '+33', '+44', '+221']
                      .map(
                        (code) => DropdownMenuItem(
                          value: code,
                          child: Text(
                            code,
                            style: GoogleFonts.outfit(
                              color: const Color(0xFF1A2741),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _selectedCountryCode = value);
                    }
                  },
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: CustomTextField(
                controller: _phoneController,
                hintText: '555-0123',
                prefixIcon: Icons.phone_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildLabel('EMAIL ADDRESS'),
        const SizedBox(height: 8),
        CustomTextField(
          controller: _sellerEmailController,
          hintText: 'john@example.com',
          prefixIcon: Icons.email_outlined,
        ),
        const SizedBox(height: 16),
        _buildLabel('RESIDENTIAL ADDRESS'),
        const SizedBox(height: 8),
        CustomTextField(
          controller: _addressController,
          hintText: 'Street, City, Zip Code',
          prefixIcon: Icons.location_on_outlined,
        ),
        const SizedBox(height: 24),
        _buildPrimaryButton(
          text: 'Submit for Verification',
          icon: Icons.lock_outline_rounded,
          onPressed: () {
            // Simulated Success - Goto OTP
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => OtpVerificationPage(
                  email: _sellerEmailController.text.isNotEmpty
                      ? _sellerEmailController.text
                      : 'seller@example.com',
                  onSuccess: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginPage(shouldAnimate: true),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        _buildPolicyText(
          'By registering, you agree to our Terms of Service and Privacy Policy.',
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
