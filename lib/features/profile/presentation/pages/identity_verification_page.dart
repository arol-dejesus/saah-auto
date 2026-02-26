import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color _accentColor = Color(0xFFFF7E1E);

class IdentityVerificationPage extends StatefulWidget {
  const IdentityVerificationPage({super.key});

  @override
  State<IdentityVerificationPage> createState() =>
      _IdentityVerificationPageState();
}

class _IdentityVerificationPageState extends State<IdentityVerificationPage> {
  bool _hasProfilePhoto = false;
  bool _hasFrontId = false;
  bool _hasBackId = false;

  bool get _hasIdDocuments => _hasFrontId && _hasBackId;

  double get _progress {
    final done = [
      _hasProfilePhoto,
      _hasIdDocuments,
      _canSubmit,
    ].where((value) => value).length;
    return done / 3;
  }

  int get _completedSteps => (_progress * 3).round().clamp(0, 3);

  bool get _canSubmit => _hasProfilePhoto && _hasFrontId && _hasBackId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFFFBF7),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
        ),
        title: Text(
          'Identity verification',
          style: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF132038),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildWorkflowCard(),
            const SizedBox(height: 14),
            _buildSelfieStep(),
            const SizedBox(height: 12),
            _buildIdStep(),
            const SizedBox(height: 12),
            _buildReviewCard(),
            const SizedBox(height: 18),
            _buildSubmitButton(),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Save for later',
                style: GoogleFonts.outfit(
                  color: const Color(0xFF7F7264),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 6),
            _buildSecurityInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkflowCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: _accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.verified_user_rounded,
                  color: _accentColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'Verification workflow',
                style: GoogleFonts.outfit(
                  color: const Color(0xFF132038),
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Complete each step to unlock secure marketplace access.',
            style: GoogleFonts.outfit(
              color: const Color(0xFF7B6F61),
              fontWeight: FontWeight.w500,
              fontSize: 13,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _WorkflowStepChip(
                index: 1,
                label: 'Selfie',
                isDone: _hasProfilePhoto,
                isCurrent: !_hasProfilePhoto,
              ),
              _WorkflowStepChip(
                index: 2,
                label: 'ID card',
                isDone: _hasIdDocuments,
                isCurrent: _hasProfilePhoto && !_hasIdDocuments,
              ),
              _WorkflowStepChip(
                index: 3,
                label: 'Submit',
                isDone: _canSubmit,
                isCurrent: _hasIdDocuments && !_canSubmit,
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: _progress,
              minHeight: 8,
              backgroundColor: const Color(0xFFFFE6CF),
              valueColor: const AlwaysStoppedAnimation<Color>(_accentColor),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                '$_completedSteps/3 completed',
                style: GoogleFonts.outfit(
                  color: const Color(0xFF132038),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              _StatePill(
                label: _canSubmit ? 'Ready to submit' : 'In progress',
                icon: _canSubmit
                    ? Icons.check_rounded
                    : Icons.timelapse_rounded,
                isDone: _canSubmit,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSelfieStep() {
    return _StepCard(
      title: '1. Profile photo',
      subtitle: 'Use a clear selfie in good light, without sunglasses or hats.',
      actionText: _hasProfilePhoto ? 'Replace photo' : 'Upload photo',
      icon: Icons.photo_camera_rounded,
      isDone: _hasProfilePhoto,
      onPressed: () => setState(() => _hasProfilePhoto = !_hasProfilePhoto),
    );
  }

  Widget _buildIdStep() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 16,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '2. National ID (front + back)',
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF132038),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Take clean photos where all corners are visible.',
            style: GoogleFonts.outfit(
              color: const Color(0xFF7B6F61),
              fontWeight: FontWeight.w500,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _DocumentButton(
                  label: 'Front side',
                  isDone: _hasFrontId,
                  onTap: () => setState(() => _hasFrontId = !_hasFrontId),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _DocumentButton(
                  label: 'Back side',
                  isDone: _hasBackId,
                  onTap: () => setState(() => _hasBackId = !_hasBackId),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: _accentColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.schedule_rounded,
              color: _accentColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Review time is usually 24 to 48 hours after submission.',
              style: GoogleFonts.outfit(
                color: const Color(0xFF7A4A21),
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      height: 52,
      child: ElevatedButton(
        onPressed: _canSubmit
            ? () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Documents submitted for verification.',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                    ),
                    backgroundColor: const Color(0xFF148046),
                  ),
                );
              }
            : null,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: _accentColor,
          disabledBackgroundColor: const Color(0xFFFFDDBF),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          _canSubmit ? 'Submit for review' : 'Complete all steps',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildSecurityInfo() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.lock_outline_rounded,
              size: 14,
              color: Color(0xFF9D8D7B),
            ),
            const SizedBox(width: 6),
            Text(
              '256-BIT ENCRYPTION',
              style: GoogleFonts.outfit(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: const Color(0xFF9D8D7B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        Text(
          'Your documents are encrypted and never shown publicly.',
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(
            fontSize: 11,
            color: const Color(0xFF9D8D7B),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _StatePill extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isDone;

  const _StatePill({
    required this.label,
    required this.icon,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFFE8F8EF) : const Color(0xFFF1E8DD),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 13,
            color: isDone ? const Color(0xFF148046) : const Color(0xFF856F58),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.outfit(
              color: isDone ? const Color(0xFF148046) : const Color(0xFF856F58),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String actionText;
  final IconData icon;
  final bool isDone;
  final VoidCallback onPressed;

  const _StepCard({
    required this.title,
    required this.subtitle,
    required this.actionText,
    required this.icon,
    required this.isDone,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 16,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: const Color(0xFF132038),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: isDone
                      ? const Color(0xFFE7FAEF)
                      : const Color(0xFFFFF3E9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isDone ? Icons.check_rounded : icon,
                  color: isDone ? const Color(0xFF148046) : _accentColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  subtitle,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF7F7264),
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onPressed,
              icon: Icon(
                isDone ? Icons.refresh_rounded : Icons.upload_rounded,
                size: 17,
              ),
              label: Text(
                actionText,
                style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _accentColor,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DocumentButton extends StatelessWidget {
  final String label;
  final bool isDone;
  final VoidCallback onTap;

  const _DocumentButton({
    required this.label,
    required this.isDone,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 124,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: isDone ? const Color(0xFFEFFBF4) : const Color(0xFFFFF8F1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isDone ? Icons.check_circle_rounded : Icons.add_a_photo_rounded,
              size: 24,
              color: isDone ? const Color(0xFF148046) : _accentColor,
            ),
            const SizedBox(height: 9),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                fontSize: 11,
                color: const Color(0xFF6D6257),
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              isDone ? 'Uploaded' : 'Tap to upload',
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w600,
                fontSize: 11,
                color: isDone
                    ? const Color(0xFF148046)
                    : const Color(0xFF998778),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkflowStepChip extends StatelessWidget {
  final int index;
  final String label;
  final bool isDone;
  final bool isCurrent;

  const _WorkflowStepChip({
    required this.index,
    required this.label,
    required this.isDone,
    required this.isCurrent,
  });

  @override
  Widget build(BuildContext context) {
    final background = isDone
        ? const Color(0xFFE9F8F0)
        : isCurrent
        ? const Color(0xFFFFF1E4)
        : const Color(0xFFF5EFE8);
    final foreground = isDone
        ? const Color(0xFF148046)
        : isCurrent
        ? _accentColor
        : const Color(0xFF8E7D6D);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: foreground,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                isDone ? '✓' : '$index',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 10,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.outfit(
              color: foreground,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
