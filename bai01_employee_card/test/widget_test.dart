import 'package:flutter_test/flutter_test.dart';
import 'package:bai01_employee_card/main.dart';

void main() {
  testWidgets('Employee Card displays details and shows SnackBar on contact',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EmployeeCardApp());

    expect(find.text('Employee Card'), findsOneWidget);
    expect(find.text('ABC TECHNOLOGY'), findsOneWidget);
    expect(find.text('Nguyễn Văn Minh'), findsOneWidget);
    expect(find.text('Flutter Developer'), findsOneWidget);
    expect(find.text('NV001'), findsWidgets);
    expect(find.text('Engineering'), findsOneWidget);
    expect(find.text('minh@abc.com'), findsOneWidget);
    expect(find.text('0987654321'), findsOneWidget);
    expect(find.text('Đang làm việc'), findsOneWidget);

    await tester.ensureVisible(find.text('Liên hệ nhân viên'));
    await tester.tap(find.text('Liên hệ nhân viên'));
    await tester.pump();

    expect(
      find.text('Liên hệ Nguyễn Văn Minh: 0987654321'),
      findsOneWidget,
    );
  });
}
