import 'package:flutter_test/flutter_test.dart';
import 'package:alfaeq_yemen/main.dart';

void main() {
  testWidgets('AlFaeq Yemen app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const AlFaeqApp());
    await tester.pumpAndSettle();

    expect(find.text('الفائق يمن'), findsOneWidget);
  });
}
