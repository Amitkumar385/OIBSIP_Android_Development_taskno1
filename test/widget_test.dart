import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter/main.dart';

void main() {
  testWidgets('App launches and shows Unit Converter title', (WidgetTester tester) async {
    await tester.pumpWidget(const UnitConverterApp());
    await tester.pumpAndSettle();
    expect(find.text('Unit Converter'), findsOneWidget);
  });
}
