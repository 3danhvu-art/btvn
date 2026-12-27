class HotelRoom {
  final String name;
  final String location;
  final String imageAsset;
  final int originalPrice;
  final int discountedPrice;
  final int discountPercent;
  final String area;
  final String capacity;
  final double rating;
  final int reviewCount;
  final String description;
  final int minNights;
  final int maxNights;

  const HotelRoom({
    required this.name,
    required this.location,
    required this.imageAsset,
    required this.originalPrice,
    required this.discountedPrice,
    required this.discountPercent,
    required this.area,
    required this.capacity,
    required this.rating,
    required this.reviewCount,
    required this.description,
    this.minNights = 1,
    this.maxNights = 30,
  });

  static const HotelRoom deluxeKing = HotelRoom(
    name: 'Deluxe King Room',
    location: 'Hà Nội, Việt Nam',
    imageAsset: 'assets/images/hotel_room.jpg',
    originalPrice: 1200000,
    discountedPrice: 900000,
    discountPercent: 25,
    area: '35m²',
    capacity: '2 người',
    rating: 4.9,
    reviewCount: 250,
    description:
        'Phòng cao cấp với diện tích 35m², giường King Size và đầy đủ tiện nghi hiện đại.',
    minNights: 1,
    maxNights: 30,
  );
}
