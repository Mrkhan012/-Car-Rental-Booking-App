import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:car_booking_app/main.dart';

void main() {
  testWidgets('App loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: CarRentalApp()),
    );

    // Verify that the login screen loads with the app name
    expect(find.text('CarRent'), findsOneWidget);
  });
}
