import 'package:flutter_test/flutter_test.dart';

import 'package:bagsh/main.dart';

void main() {
  testWidgets('renders joloonii kurs home shell', (WidgetTester tester) async {
    await tester.pumpWidget(const BagshApp());

    expect(find.text('Joloonii Kurs'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Courses'), findsOneWidget);
  });
}
