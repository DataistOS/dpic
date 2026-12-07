// test/widget_test.dart
import 'package:flutter_test/flutter_test.dart';

import 'package:dpic/app.dart';

void main() {
  testWidgets('DpicApp builds and renders without crashing', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DpicApp());
    await tester.pump();

    expect(find.byType(DpicApp), findsOneWidget);
  });
}
