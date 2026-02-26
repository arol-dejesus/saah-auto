import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:saah_auto/features/admin/presentation/widgets/pending_listing_item.dart';
import 'package:saah_auto/features/admin/presentation/pages/listing_review_page.dart';

class PendingListingsPage extends StatefulWidget {
  final bool showBackButton;

  const PendingListingsPage({super.key, this.showBackButton = true});

  @override
  State<PendingListingsPage> createState() => _PendingListingsPageState();
}

class _PendingListingsPageState extends State<PendingListingsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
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
          'Pending Listings',
          style: GoogleFonts.outfit(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black),
            onPressed: () {},
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.orange,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.orange,
          labelStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: 'Pending (12)'),
            Tab(text: 'Active'),
            Tab(text: 'Archived'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Pending Tab
          ListView(
            padding: const EdgeInsets.all(16),
            children: [
              PendingListingItem(
                title: 'Toyota Corolla 2020',
                price: '\$18,500',
                listedBy: 'John Doe',
                timeAgo: '2h ago',
                imageUrl: '', // Local asset used in widget
                onViewDetails: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ListingReviewPage(),
                    ),
                  );
                },
              ),
              PendingListingItem(
                title: 'Honda Civic 2019',
                price: '\$16,200',
                listedBy: 'Sarah Smith',
                timeAgo: '5h ago',
                imageUrl: 'assets/images/hero_car.png',
                onViewDetails: () {},
              ),
              PendingListingItem(
                title: 'Ford F-150 2021',
                price: '\$42,000',
                listedBy: 'Mike Johnson',
                timeAgo: '1d ago',
                imageUrl: 'assets/images/hero_car.png',
                onViewDetails: () {},
              ),
              PendingListingItem(
                title: 'BMW 3 Series 2018',
                price: '\$24,800',
                listedBy: 'Elena Rodriguez',
                timeAgo: '1d ago',
                imageUrl: 'assets/images/hero_car.png',
                onViewDetails: () {},
              ),
            ],
          ),

          // Active Tab (Placeholder)
          Center(child: Text('Active Listings', style: GoogleFonts.outfit())),

          // Archived Tab (Placeholder)
          Center(child: Text('Archived Listings', style: GoogleFonts.outfit())),
        ],
      ),
    );
  }
}
