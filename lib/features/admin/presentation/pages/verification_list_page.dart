import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saah_auto/features/admin/presentation/widgets/verification_list_item.dart';
import 'package:saah_auto/features/admin/presentation/pages/verification_review_page.dart';

class VerificationListPage extends StatefulWidget {
  final bool showBackButton;

  const VerificationListPage({super.key, this.showBackButton = true});

  @override
  State<VerificationListPage> createState() => _VerificationListPageState();
}

class _VerificationListPageState extends State<VerificationListPage> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = ['All (24)', 'Pending (18)', 'Priority (6)'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: widget.showBackButton
            ? IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.black,
                  size: 20,
                ),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        title: Text(
          'Verification List',
          style: GoogleFonts.outfit(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search by name or email...',
                  hintStyle: GoogleFonts.outfit(color: Colors.grey.shade500),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            ),
          ),

          // Filters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: List.generate(_filters.length, (index) {
                final isSelected = _selectedFilterIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedFilterIndex = index;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Colors.orange
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _filters[index],
                        style: GoogleFonts.outfit(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 16),

          // List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                VerificationListItem(
                  name: 'John Cooper',
                  email: 'j.cooper@example.com',
                  date: 'Oct 24, 2023',
                  status: 'Pending',
                  imageUrl: '', // Local asset used in widget

                  onReview: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const VerificationReviewPage(),
                      ),
                    );
                  },
                ),
                VerificationListItem(
                  name: 'Sarah Jenkins',
                  email: 'sarah.j@outlook.com',
                  date: 'Oct 23, 2023',
                  status: 'Pending',
                  imageUrl: '', // Local asset used in widget
                  onReview: () {},
                ),
                VerificationListItem(
                  name: 'Michael Ross',
                  email: 'mross.biz@gmail.com',
                  date: 'Oct 23, 2023',
                  status: 'Pending',
                  imageUrl: '', // Local asset used in widget
                  onReview: () {},
                ),
                VerificationListItem(
                  name: 'Elena Rodriguez',
                  email: 'elena.rod@services.com',
                  date: 'Oct 22, 2023',
                  status: 'Pending',
                  imageUrl: '', // Local asset used in widget
                  onReview: () {},
                ),
                VerificationListItem(
                  name: 'David Kim',
                  email: 'd.kim@global.net',
                  date: 'Oct 21, 2023',
                  status: 'Pending',
                  imageUrl: '', // Local asset used in widget
                  onReview: () {},
                ),
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Center(
                    child: Text(
                      'End of list • 18 verifications remaining',
                      style: GoogleFonts.outfit(
                        color: Colors.grey.shade400,
                        fontSize: 12,
                      ),
                    ),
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
