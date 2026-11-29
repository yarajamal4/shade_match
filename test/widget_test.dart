import 'package:flutter_test/flutter_test.dart';
import 'package:project/app.dart';

void main() {
  testWidgets('ShadeMatch starts', (WidgetTester tester) async {
    await tester.pumpWidget(const ShadeMatchApp());
    expect(find.text('ShadeMatch'), findsOneWidget);
  });
}
