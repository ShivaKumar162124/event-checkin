
import 'package:flutter_test/flutter_test.dart';
import 'package:event_checkin/main.dart';

void main() {
  testWidgets('Event Check-in app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const EventCheckInApp());

    await tester.pump();

    expect(find.text('Event Check-in'), findsOneWidget);
  });
}
