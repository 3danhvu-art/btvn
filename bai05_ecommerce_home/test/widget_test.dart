// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bai05_ecommerce_home/main.dart';

void main() {
  testWidgets('E-Commerce Home handles cart, favorites, category filter, promo, and responsive columns',
      (WidgetTester tester) async {
    // 1. Standard mobile width (412px -> 2 columns; content width = 412 - 32 = 380)
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const EcommerceHomeApp());

    expect(find.textContaining('TechStore'), findsOneWidget);
    expect(find.byKey(const Key('product_grid_cols_2')), findsOneWidget);
    expect(find.text('-13%'), findsOneWidget);
    expect(find.text('-11%'), findsOneWidget);
    expect(find.text('-25%'), findsNWidgets(2));

    // Add to cart -> badge becomes 1
    final addIphone = find.byKey(const Key('add_iphone_16'));
    await tester.ensureVisible(addIphone);
    await tester.tap(addIphone);
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('cart_badge_count'))).data,
      '1',
    );

    // Favorite product -> total becomes 1
    final favIphone = find.byKey(const Key('fav_iphone_16'));
    await tester.ensureVisible(favIphone);
    await tester.tap(favIphone);
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('favorite_total_count'))).data,
      '1',
    );

    // Filter category -> only Laptop shown
    final laptopCat = find.byKey(const Key('category_laptop'));
    await tester.ensureVisible(laptopCat);
    await tester.tap(laptopCat);
    await tester.pump();
    expect(find.text('MacBook Air'), findsOneWidget);
    expect(find.text('iPhone 16'), findsNothing);

    // Reset filter via Xem tất cả
    await tester.tap(find.byKey(const Key('view_all_categories_btn')));
    await tester.pump();
    expect(find.text('iPhone 16'), findsOneWidget);

    // Promo button shows SnackBar
    final buyNow = find.byKey(const Key('buy_now_btn'));
    await tester.ensureVisible(buyNow);
    await tester.tap(buyNow);
    await tester.pump();
    expect(find.textContaining('Giảm đến 50%'), findsWidgets);

    // 2. Narrow width (< 360 -> 1 column)
    tester.view.physicalSize = const Size(340, 800);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('product_grid_cols_1')), findsOneWidget);

    // 3. Tablet/wide width (>= 600 -> 4 columns; content width = 760 - 32 = 728)
    tester.view.physicalSize = const Size(760, 900);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('product_grid_cols_4')), findsOneWidget);
  });
}
