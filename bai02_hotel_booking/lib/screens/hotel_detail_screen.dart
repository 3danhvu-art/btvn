// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/hotel_room.dart';
import '../utils/booking_calculator.dart';
import '../widgets/amenity_item.dart';
import '../widgets/night_selector.dart';

class HotelDetailScreen extends StatefulWidget {
  final HotelRoom room;

  const HotelDetailScreen({
    super.key,
    this.room = HotelRoom.deluxeKing,
  });

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen> {
  int _numberOfNights = 1;
  bool _isFavorite = false;

  void _incrementNights() {
    if (_numberOfNights < widget.room.maxNights) {
      setState(() {
        _numberOfNights++;
      });
    }
  }

  void _decrementNights() {
    if (_numberOfNights > widget.room.minNights) {
      setState(() {
        _numberOfNights--;
      });
    }
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  void _bookRoom(BookingPriceSummary summary) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    final String bonusNote = summary.hasLongStayDiscount
        ? ' (đã giảm thêm 10%)'
        : '';
    messenger.showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Đặt ${widget.room.name}: $_numberOfNights đêm - Tổng tiền: ${formatVnd(summary.totalPrice)}$bonusNote',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF0369A1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final HotelRoom room = widget.room;
    final BookingPriceSummary summary = BookingCalculator.calculate(
      pricePerNight: room.discountedPrice,
      numberOfNights: _numberOfNights,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          'Hotel Detail',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A),
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFFE2E8F0)),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRoomImageBanner(room),
                  const SizedBox(height: 16),
                  _buildMainInfoCard(room),
                  const SizedBox(height: 16),
                  _buildPricingAndBookingCard(room, summary),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoomImageBanner(HotelRoom room) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(15, 23, 42, 0.14),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            AspectRatio(
              aspectRatio: 16 / 10,
              child: Image.asset(
                room.imageAsset,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color.fromRGBO(15, 23, 42, 0.22),
                      Colors.transparent,
                      const Color.fromRGBO(15, 23, 42, 0.45),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 14,
              left: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(239, 68, 68, 0.35),
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  '-${room.discountPercent}%',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                key: const Key('favorite_button'),
                onTap: _toggleFavorite,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(255, 255, 255, 0.94),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromRGBO(15, 23, 42, 0.16),
                        blurRadius: 10,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(
                    _isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: _isFavorite
                        ? const Color(0xFFEF4444)
                        : const Color(0xFF475569),
                    size: 22,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 12,
              left: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(15, 23, 42, 0.72),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.square_foot_rounded,
                      color: Colors.white,
                      size: 15,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      room.area,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainInfoCard(HotelRoom room) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(15, 23, 42, 0.06),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            room.name,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(
                Icons.location_on_rounded,
                size: 18,
                color: Color(0xFF0284C7),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  room.location,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Row(
                children: [
                  Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 19),
                  Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 19),
                  Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 19),
                  Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 19),
                  Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 19),
                ],
              ),
              const SizedBox(width: 8),
              Text(
                '${room.rating} (${room.reviewCount} đánh giá)',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF334155),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          const SizedBox(height: 16),
          const Text(
            'Tiện nghi phòng',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(
                child: AmenityItem(
                  icon: Icons.wifi_rounded,
                  label: 'Wi-Fi',
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AmenityItem(
                  icon: Icons.people_outline_rounded,
                  label: room.capacity,
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: AmenityItem(
                  icon: Icons.ac_unit_rounded,
                  label: 'Điều hòa',
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: AmenityItem(
                  icon: Icons.tv_rounded,
                  label: 'Smart TV',
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Mô tả',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            room.description,
            style: const TextStyle(
              fontSize: 14,
              height: 1.55,
              color: Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPricingAndBookingCard(
    HotelRoom room,
    BookingPriceSummary summary,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(15, 23, 42, 0.08),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.end,
                      spacing: 4,
                      runSpacing: 2,
                      children: [
                        Text(
                          formatVnd(room.discountedPrice),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0284C7),
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 3),
                          child: Text(
                            '/ đêm',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF64748B),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      formatVnd(room.originalPrice),
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF94A3B8),
                        decoration: TextDecoration.lineThrough,
                        decorationThickness: 1.6,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEF2F2),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFFECACA)),
                ),
                child: Text(
                  'Tiết kiệm ${room.discountPercent}%',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFDC2626),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Số đêm',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Từ 1 đến 30 đêm',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
              NightSelector(
                nights: _numberOfNights,
                minNights: room.minNights,
                maxNights: room.maxNights,
                onDecrement: _decrementNights,
                onIncrement: _incrementNights,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: summary.hasLongStayDiscount
                  ? const Color(0xFFECFDF5)
                  : const Color(0xFFF0F9FF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: summary.hasLongStayDiscount
                    ? const Color(0xFF86EFAC)
                    : const Color(0xFFBAE6FD),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  summary.hasLongStayDiscount
                      ? Icons.local_offer_rounded
                      : Icons.info_outline_rounded,
                  size: 18,
                  color: summary.hasLongStayDiscount
                      ? const Color(0xFF15803D)
                      : const Color(0xFF0369A1),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    summary.hasLongStayDiscount
                        ? 'Ưu đãi lưu trú dài ngày: Giảm thêm 10% (-${formatVnd(summary.extraDiscountAmount)})'
                        : 'Đặt từ 5 đêm trở lên được giảm thêm 10% trên tổng tiền!',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: summary.hasLongStayDiscount
                          ? const Color(0xFF15803D)
                          : const Color(0xFF0369A1),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Tổng tiền',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF334155),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (summary.hasLongStayDiscount)
                    Text(
                      formatVnd(summary.subtotal),
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF94A3B8),
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  Text(
                    formatVnd(summary.totalPrice),
                    key: const Key('total_price_text'),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _bookRoom(summary),
              icon: const Icon(Icons.hotel_class_rounded, size: 20),
              label: const Text(
                'Đặt phòng ngay',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0284C7),
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
