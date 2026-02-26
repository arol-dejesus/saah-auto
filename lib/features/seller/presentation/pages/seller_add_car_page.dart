import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saah_auto/core/constants/app_colors.dart';

class SellerAddCarPage extends StatefulWidget {
  const SellerAddCarPage({super.key});

  @override
  State<SellerAddCarPage> createState() => _SellerAddCarPageState();
}

class _SellerAddCarPageState extends State<SellerAddCarPage> {
  static const Color _accent = Color(0xFFFF7E1E);

  String? _selectedMake;
  String? _selectedModel;
  int? _selectedYear;
  String _condition = 'Used';

  final _mileageController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  bool _allowNegotiation = true;
  bool _hasOwnershipDoc = false;

  final List<String> _makes = ['Honda', 'Toyota', 'Ford', 'BMW', 'Mercedes'];
  final List<String> _models = ['Civic', 'Camry', 'Escape', 'X5', 'C-Class'];
  final List<int> _years = List.generate(20, (i) => DateTime.now().year - i);
  final List<String> _photos = ['assets/images/hero_car.png'];

  @override
  void dispose() {
    _mileageController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  bool get _canSubmit {
    return _selectedMake != null &&
        _selectedModel != null &&
        _selectedYear != null &&
        _priceController.text.trim().isNotEmpty &&
        _photos.isNotEmpty &&
        _hasOwnershipDoc;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Create Listing',
          style: GoogleFonts.outfit(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Save Draft',
              style: GoogleFonts.outfit(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 980;

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1220),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildWorkflowHeader(),
                    const SizedBox(height: 14),
                    if (isDesktop)
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 12,
                            child: Column(
                              children: [
                                _buildBasicsSection(),
                                const SizedBox(height: 12),
                                _buildDetailsSection(),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 10,
                            child: Column(
                              children: [
                                _buildMediaSection(),
                                const SizedBox(height: 12),
                                _buildVerificationSection(),
                                const SizedBox(height: 12),
                                _buildPreviewCard(),
                              ],
                            ),
                          ),
                        ],
                      )
                    else
                      Column(
                        children: [
                          _buildBasicsSection(),
                          const SizedBox(height: 12),
                          _buildMediaSection(),
                          const SizedBox(height: 12),
                          _buildDetailsSection(),
                          const SizedBox(height: 12),
                          _buildVerificationSection(),
                          const SizedBox(height: 12),
                          _buildPreviewCard(),
                        ],
                      ),
                    const SizedBox(height: 16),
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWorkflowHeader() {
    final progress = [
      _selectedMake != null && _selectedModel != null && _selectedYear != null,
      _photos.isNotEmpty,
      _hasOwnershipDoc,
    ].where((v) => v).length;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFFFFF), Color(0xFFFFF3E6)],
        ),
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
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: _accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.directions_car_filled_rounded,
                  color: _accent,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Listing workflow',
                  style: GoogleFonts.outfit(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Text(
                '$progress/3 done',
                style: GoogleFonts.outfit(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _FlowChip(
                  label: 'Basics',
                  isDone:
                      _selectedMake != null &&
                      _selectedModel != null &&
                      _selectedYear != null,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _FlowChip(label: 'Media', isDone: _photos.isNotEmpty),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _FlowChip(
                  label: 'Verification',
                  isDone: _hasOwnershipDoc,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBasicsSection() {
    return _SectionCard(
      title: 'Vehicle Basics',
      subtitle: 'Provide the core information buyers care about first.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildLabel('Make'),
          const SizedBox(height: 8),
          _buildDropdown<String>(
            value: _selectedMake,
            hint: 'Select make',
            items: _makes,
            onChanged: (value) => setState(() => _selectedMake = value),
          ),
          const SizedBox(height: 12),
          _buildLabel('Model'),
          const SizedBox(height: 8),
          _buildDropdown<String>(
            value: _selectedModel,
            hint: 'Select model',
            items: _models,
            onChanged: (value) => setState(() => _selectedModel = value),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel('Year'),
                    const SizedBox(height: 8),
                    _buildDropdown<int>(
                      value: _selectedYear,
                      hint: '2024',
                      items: _years,
                      onChanged: (value) =>
                          setState(() => _selectedYear = value),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel('Mileage'),
                    const SizedBox(height: 8),
                    _buildInput(
                      controller: _mileageController,
                      hint: 'e.g. 45000',
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildLabel('Asking Price (USD)'),
          const SizedBox(height: 8),
          _buildInput(
            controller: _priceController,
            hint: 'e.g. 18500',
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 12),
          _buildLabel('Condition'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildConditionChip('Used'),
              _buildConditionChip('New'),
              _buildConditionChip('Certified Pre-Owned'),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Allow negotiation',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Switch(
                value: _allowNegotiation,
                onChanged: (value) => setState(() => _allowNegotiation = value),
                activeThumbColor: _accent,
                activeTrackColor: _accent.withValues(alpha: 0.35),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMediaSection() {
    return _SectionCard(
      title: 'Photos',
      subtitle: 'High quality photos boost trust and conversion.',
      trailing: Text(
        '${_photos.length}/10',
        style: GoogleFonts.outfit(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w700,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildAddPhotoTile(),
                const SizedBox(width: 10),
                ..._photos.asMap().entries.map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: _buildPhotoTile(entry.key, entry.value),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Tip: The first image will be used as cover in search results.',
            style: GoogleFonts.outfit(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsSection() {
    return _SectionCard(
      title: 'Description',
      subtitle: 'Tell buyers what makes this car worth contacting you for.',
      child: _buildInput(
        controller: _descriptionController,
        hint:
            'Maintenance history, upgrades, condition notes, and reason for sale...',
        maxLines: 6,
      ),
    );
  }

  Widget _buildVerificationSection() {
    return _SectionCard(
      title: 'Ownership Verification',
      subtitle: 'Only admins can view this document. It is never public.',
      child: InkWell(
        onTap: () => setState(() => _hasOwnershipDoc = !_hasOwnershipDoc),
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
          decoration: BoxDecoration(
            color: _hasOwnershipDoc
                ? const Color(0xFFEFFBF4)
                : const Color(0xFFFFF8F1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Icon(
                _hasOwnershipDoc
                    ? Icons.check_circle_rounded
                    : Icons.upload_file_rounded,
                color: _hasOwnershipDoc ? const Color(0xFF148046) : _accent,
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _hasOwnershipDoc
                          ? 'Document uploaded'
                          : 'Upload registration or title',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _hasOwnershipDoc
                          ? 'Tap to replace document'
                          : 'PNG, JPG or PDF • private verification only',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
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

  Widget _buildPreviewCard() {
    final title =
        '${_selectedYear ?? '----'} ${_selectedMake ?? 'Make'} ${_selectedModel ?? 'Model'}';
    final mileage = _mileageController.text.trim().isEmpty
        ? '-- mi'
        : '${_mileageController.text.trim()} mi';
    final price = _priceController.text.trim().isEmpty
        ? '--'
        : '\$${_priceController.text.trim()}';

    return _SectionCard(
      title: 'Quick Preview',
      subtitle: 'How your listing card will look in buyer feed.',
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8F1),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                _photos.first,
                width: 86,
                height: 66,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$mileage • $_condition',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    price,
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: _accent,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.textPrimary,
              side: const BorderSide(color: Color(0xFFE4DCCF)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              'Save Draft',
              style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: ElevatedButton.icon(
            onPressed: _canSubmit
                ? () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: const Color(0xFF148046),
                        content: Text(
                          'Listing submitted for admin review.',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                    Navigator.pop(context);
                  }
                : null,
            icon: const Icon(Icons.publish_rounded),
            label: Text(
              _canSubmit ? 'Submit Listing' : 'Complete required fields',
              style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: _accent,
              disabledBackgroundColor: const Color(0xFFFFDDBF),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLabel(String label) {
    return Text(
      label,
      style: GoogleFonts.outfit(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildDropdown<T>({
    required T? value,
    required String hint,
    required List<T> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          hint: Text(
            hint,
            style: GoogleFonts.outfit(
              color: const Color(0xFF9A8A7A),
              fontWeight: FontWeight.w500,
            ),
          ),
          items: items
              .map(
                (item) => DropdownMenuItem<T>(
                  value: item,
                  child: Text(
                    item.toString(),
                    style: GoogleFonts.outfit(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
          icon: const Icon(Icons.keyboard_arrow_down_rounded),
        ),
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFFFF8F1),
        hintText: hint,
        hintStyle: GoogleFonts.outfit(
          color: const Color(0xFF9A8A7A),
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
      style: GoogleFonts.outfit(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
      onChanged: (_) => setState(() {}),
    );
  }

  Widget _buildConditionChip(String label) {
    final isSelected = _condition == label;
    return InkWell(
      onTap: () => setState(() => _condition = label),
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: isSelected ? _accent : const Color(0xFFFFF8F1),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildAddPhotoTile() {
    return InkWell(
      onTap: () {
        if (_photos.length >= 10) {
          return;
        }
        setState(() => _photos.add('assets/images/hero_car.png'));
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 116,
        height: 116,
        decoration: BoxDecoration(
          color: const Color(0xFFFFF1E4),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add_a_photo_outlined, color: _accent),
            const SizedBox(height: 6),
            Text(
              'Add photo',
              style: GoogleFonts.outfit(
                color: const Color(0xFF9A5A16),
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoTile(int index, String path) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.asset(path, width: 116, height: 116, fit: BoxFit.cover),
        ),
        Positioned(
          top: 6,
          right: 6,
          child: InkWell(
            onTap: () {
              if (_photos.length <= 1) {
                return;
              }
              setState(() => _photos.removeAt(index));
            },
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close_rounded,
                color: Colors.white,
                size: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;
  final Widget? trailing;

  const _SectionCard({
    required this.title,
    required this.subtitle,
    required this.child,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _FlowChip extends StatelessWidget {
  final String label;
  final bool isDone;

  const _FlowChip({required this.label, required this.isDone});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: isDone ? const Color(0xFFE9F8F0) : const Color(0xFFF6EFE7),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isDone ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
            size: 14,
            color: isDone ? const Color(0xFF148046) : const Color(0xFF988674),
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: isDone
                    ? const Color(0xFF148046)
                    : const Color(0xFF988674),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
