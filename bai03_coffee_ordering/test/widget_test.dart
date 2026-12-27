// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bai03_coffee_ordering/main.dart';

void main() {
  testWidgets('Coffee Ordering matches assignment example calculation (140.000 đ)',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CoffeeOrderingApp());

    // Default: Size M = 45.000 đ, qty 1
    expect(find.text('Caramel Macchiato'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('total_payment_text'))).data,
      '45.000 đ',
    );

    // Select Size L (55.000 đ)
    final sizeL = find.byKey(const Key('size_L'));
    await tester.ensureVisible(sizeL);
    await tester.tap(sizeL);
    await tester.pump();

    // Select Trân châu (+5.000) & Kem cheese (+10.000)
    final pearl = find.byKey(const Key('topping_pearl'));
    await tester.ensureVisible(pearl);
    await tester.tap(pearl);
    await tester.pump();

    final cheese = find.byKey(const Key('topping_cheese'));
    await tester.ensureVisible(cheese);
    await tester.tap(cheese);
    await tester.pump();

    // Quantity = 2
    final plus = find.byKey(const Key('qty_plus'));
    await tester.ensureVisible(plus);
    await tester.tap(plus);
    await tester.pump();

    // (55.000 + 5.000 + 10.000) * 2 = 140.000 đ
    expect(
      tester.widget<Text>(find.byKey(const Key('total_payment_text'))).data,
      '140.000 đ',
    );

    final addBtn = find.text('Thêm vào đơn hàng');
    await tester.ensureVisible(addBtn);
    await tester.tap(addBtn);
    await tester.pump();

    expect(find.textContaining('140.000 đ'), findsWidgets);
  });
}
