import 'package:flutter_test/flutter_test.dart';
import 'package:multi_store/main.dart';

void main() {
  testWidgets('MultiStoreApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MultiStoreApp());

    // Verify that splash / welcome text or app title appears.
    expect(find.text('UK Local'), findsOneWidget);

    // Advance timer for splash navigation
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
