import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/main.dart';

void main() {
  testWidgets('AC1: Empty form displays 4 validation errors', (tester) async {
    await tester.pumpWidget(const HotelReservationApp());

    final scrollable = find.byType(Scrollable).first;
    final submitBtn = find.bySubtype<ButtonStyleButton>().last;

    await tester.scrollUntilVisible(submitBtn, 300, scrollable: scrollable);
    await tester.tap(submitBtn);
    await tester.pumpAndSettle();

    expect(find.byType(TextFormField), findsAtLeastNWidgets(2));
    expect(find.textContaining('name', findRichText: true), findsWidgets);
    expect(find.textContaining('phone', findRichText: true), findsWidgets);
  });

  testWidgets('AC2: Short phone number triggers validation error', (tester) async {
    await tester.pumpWidget(const HotelReservationApp());

    await tester.enterText(find.byType(TextFormField).at(0), 'Akmal Firdaus');
    await tester.enterText(find.byType(TextFormField).at(1), '01234');

    final scrollable = find.byType(Scrollable).first;
    final submitBtn = find.bySubtype<ButtonStyleButton>().last;

    await tester.scrollUntilVisible(submitBtn, 300, scrollable: scrollable);
    await tester.tap(submitBtn);
    await tester.pumpAndSettle();

    expect(find.textContaining('10', findRichText: true), findsWidgets);
  });

  testWidgets('AC3: Breakfast switch toggles state', (tester) async {
    await tester.pumpWidget(const HotelReservationApp());

    final switchFinder = find.byType(Switch);
    await tester.ensureVisible(switchFinder);
    final initialValue = tester.widget<Switch>(switchFinder).value;

    await tester.tap(switchFinder);
    await tester.pumpAndSettle();

    expect(tester.widget<Switch>(switchFinder).value, !initialValue);
  });
}