import 'package:booking_app/core/notifications/reminder_service.dart';
import 'package:booking_app/features/bookings/data/booking_repository.dart';
import 'package:booking_app/features/bookings/domain/booking.dart';
import 'package:booking_app/features/bookings/presentation/my_bookings_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fakes.dart';
import '../helpers/mocks.dart';
import '../helpers/pump_app.dart';

void main() {
  late MockBookingRepository repo;
  late FakeReminderScheduler reminders;
  final zh = l10nFor(const Locale('zh'));

  setUpAll(setUpWidgetTests);

  setUp(() {
    repo = MockBookingRepository();
    reminders = FakeReminderScheduler();
  });

  testWidgets('lists upcoming bookings and syncs their reminders', (tester) async {
    final upcoming = [booking(id: 1), booking(id: 2, shopName: '青石髮藝')];
    when(() => repo.mine(BookingScope.upcoming)).thenAnswer((_) async => upcoming);
    when(() => repo.mine(BookingScope.past)).thenAnswer((_) async => []);

    await pumpApp(
      tester,
      const MyBookingsPage(),
      overrides: [
        bookingRepositoryProvider.overrideWithValue(repo),
        reminderSchedulerProvider.overrideWithValue(reminders),
      ],
    );

    expect(find.text('森日咖啡'), findsOneWidget);
    expect(find.text('青石髮藝'), findsOneWidget);
    expect(find.text(zh.statusConfirmed), findsNWidgets(2));
    expect(reminders.lastSync, upcoming);
  });

  testWidgets('the past tab shows an empty message when there is nothing', (tester) async {
    when(() => repo.mine(BookingScope.upcoming)).thenAnswer((_) async => []);
    when(() => repo.mine(BookingScope.past)).thenAnswer((_) async => []);

    await pumpApp(
      tester,
      const MyBookingsPage(),
      overrides: [
        bookingRepositoryProvider.overrideWithValue(repo),
        reminderSchedulerProvider.overrideWithValue(reminders),
      ],
    );
    expect(find.text(zh.noUpcomingBookings), findsOneWidget);

    await tester.tap(find.text(zh.past));
    await tester.pumpAndSettle();

    expect(find.text(zh.noPastBookings), findsOneWidget);
  });

  testWidgets('a failed load shows the error with a retry button that works', (tester) async {
    var attempts = 0;
    when(() => repo.mine(BookingScope.upcoming)).thenAnswer((_) async {
      if (attempts++ == 0) throw Exception('offline');
      return [booking()];
    });
    when(() => repo.mine(BookingScope.past)).thenAnswer((_) async => []);

    await pumpApp(
      tester,
      const MyBookingsPage(),
      overrides: [
        bookingRepositoryProvider.overrideWithValue(repo),
        reminderSchedulerProvider.overrideWithValue(reminders),
      ],
    );
    expect(find.text(zh.errorUnknown), findsOneWidget);

    await tester.tap(find.text(zh.retry));
    await tester.pumpAndSettle();

    expect(find.text('森日咖啡'), findsOneWidget);
  });
}
