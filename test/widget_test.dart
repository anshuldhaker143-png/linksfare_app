import 'package:flutter_test/flutter_test.dart';
import 'package:linksfare_app/main.dart';

void main() {
  testWidgets('LinksfareApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const LinksfareApp());
    expect(find.byType(LinksfareApp), findsOneWidget);
  });
}
