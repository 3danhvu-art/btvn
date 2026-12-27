// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bai02_hotel_booking/main.dart';

void main() {
  testWidgets('Hotel Booking calculates price, applies 5-night 10% discount, and books',
      (WidgetTester tester) async {
    await tester.pumpWidget(const HotelBookingApp());

    expect(find.text('Deluxe King Room'), findsOneWidget);
    expect(find.text('Hà Nội, Việt Nam'), findsOneWidget);
    expect(find.text('900.000 đ'), findsWidgets);
    expect(find.text('1.200.000 đ'), findsOneWidget);

    // Toggle favorite
    await tester.tap(find.byKey(const Key('favorite_button')));
    await tester.pump();
    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);

    // Increase nights from 1 to 5 (5 * 900,000 = 4,500,000 -> -10% = 4,050,000)
    final addButton = find.byIcon(Icons.add_rounded);
    await tester.ensureVisible(addButton);
    for (int i = 0; i < 4; i++) {
      await tester.tap(addButton);
      await tester.pump();
    }

    expect(find.text('5'), findsOneWidget);
    expect(find.text('4.050.000 đ'), findsOneWidget);

    // Tap Book Now
    final bookBtn = find.text('Đặt phòng ngay');
    await tester.ensureVisible(bookBtn);
    await tester.tap(bookBtn);
    await tester.pump();

    expect(
      find.textContaining('5 đêm - Tổng tiền: 4.050.000 đ'),
      findsOneWidget,
    );
  });
}
