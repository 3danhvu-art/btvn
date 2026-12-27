// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bai04_finance_dashboard/main.dart';

void main() {
  testWidgets('Finance Dashboard updates balance, toggles visibility, prevents overdraft, and resets',
      (WidgetTester tester) async {
    await tester.pumpWidget(const FinanceDashboardApp());

    expect(find.text('Nguyễn Văn An'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('balance_text'))).data,
      '8.500.000 đ',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('income_text'))).data,
      '15.000.000 đ',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('expense_text'))).data,
      '6.500.000 đ',
    );

    // Add income (+500.000) -> 9.000.000
    await tester.tap(find.byKey(const Key('add_income_btn')));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('balance_text'))).data,
      '9.000.000 đ',
    );

    // Add expense (+200.000) -> 8.800.000
    await tester.tap(find.byKey(const Key('add_expense_btn')));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('balance_text'))).data,
      '8.800.000 đ',
    );

    // Hide balance
    await tester.tap(find.byKey(const Key('toggle_balance_visibility')));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('balance_text'))).data,
      '•••••••• đ',
    );

    // Reset data
    final resetBtn = find.byKey(const Key('reset_btn'));
    await tester.ensureVisible(resetBtn);
    await tester.tap(resetBtn);
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('balance_text'))).data,
      '8.500.000 đ',
    );

    // Verify cannot spend past balance: 8,500,000 / 200,000 = 42 clicks leaves 100,000
    final expenseBtn = find.byKey(const Key('add_expense_btn'));
    await tester.ensureVisible(expenseBtn);
    for (int i = 0; i < 43; i++) {
      await tester.tap(expenseBtn);
      await tester.pump();
    }
    expect(
      tester.widget<Text>(find.byKey(const Key('balance_text'))).data,
      '100.000 đ',
    );
    expect(find.textContaining('Số dư không đủ'), findsOneWidget);
  });
}
