class Seller {
  final String name;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final bool isVerified;

  const Seller({
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    this.isVerified = false,
  });
}
