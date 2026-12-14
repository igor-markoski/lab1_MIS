import 'package:flutter_test/flutter_test.dart';
import 'package:exam_schedule/main.dart';

void main() {
  testWidgets('Title is shown', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Распоред за испити - 233003'), findsOneWidget);
  });
}
