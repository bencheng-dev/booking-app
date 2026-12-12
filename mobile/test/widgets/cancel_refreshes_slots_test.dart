import 'package:booking_app/core/notifications/reminder_service.dart';
import 'package:booking_app/features/bookings/data/booking_repository.dart';
import 'package:booking_app/features/bookings/domain/booking.dart';
import 'package:booking_app/features/bookings/presentation/booking_detail_page.dart';
import 'package:booking_app/features/shops/data/shop_repository.dart';
import 'package:booking_app/features/shops/domain/shop_models.dart';
import 'package:booking_app/features/shops/presentation/slot_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fakes.dart';
import '../helpers/mocks.dart';
import '../helpers/pump_app.dart';

/// Regression: cancelling a booking used to leave its slot shown as taken in the Shops tab
/// (that page stays alive in its tab, and the slot cache was never refreshed).
void main() {
  setUpAll(() async {
    await setUpWidgetTests();
    registerFallbackValue(DateTime(2026));
  });

  testWidgets('cancelling a booking reloads the slots that other screens are showing', (tester) async {
    final shops = MockShopRepository();
    final bookings = MockBookingRepository();
    final reminders = FakeReminderScheduler();
    final start = DateTime.now().toUtc().add(const Duration(days: 2));
    final mine = booking(start: start.toIso8601String(), end: start.add(const Duration(hours: 1)).toIso8601String());
    when(() => bookings.get(1)).thenAnswer((_) async => mine);
    when(() => bookings.cancel(1)).thenAnswer((_) async => mine.copyWith(status: BookingStatus.cancelled));
    when(() => shops.availability(1, any())).thenAnswer(
      (_) async => const Availability(shopId: 1, date: '2026-12-15', timezone: 'Asia/Taipei', closed: false, slots: []),
    );

    // The booking detail page, plus a slot picker standing in for the Shops tab that stays alive.
    await pumpApp(
      tester,
      Column(
        children: [
          const Expanded(child: BookingDetailPage(bookingId: 1)),
          SizedBox(
            height: 300,
            child: Material(
              child: SlotPicker(shopId: 1, timezone: 'Asia/Taipei', selected: null, onSelected: (_) {}),
            ),
          ),
        ],
      ),
      overrides: [
        shopRepositoryProvider.overrideWithValue(shops),
        bookingRepositoryProvider.overrideWithValue(bookings),
        reminderSchedulerProvider.overrideWithValue(reminders),
      ],
    );
    verify(() => shops.availability(1, any())).called(1);

    await tester.tap(find.byKey(const Key('cancel-booking')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10nFor(const Locale('zh')).confirmCancelBooking));
    await tester.pumpAndSettle();

    verify(() => shops.availability(1, any())).called(1); // reloaded once more after the cancel
    expect(reminders.cancelled, [1]);
  });
}
