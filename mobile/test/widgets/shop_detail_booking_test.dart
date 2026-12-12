import 'package:booking_app/core/network/api_exception.dart';
import 'package:booking_app/core/notifications/reminder_service.dart';
import 'package:booking_app/core/time/shop_date_time.dart';
import 'package:booking_app/features/bookings/data/booking_repository.dart';
import 'package:booking_app/features/shops/data/shop_repository.dart';
import 'package:booking_app/features/shops/domain/shop_models.dart';
import 'package:booking_app/features/shops/presentation/shop_detail_page.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fakes.dart';
import '../helpers/mocks.dart';
import '../helpers/pump_app.dart';

void main() {
  late MockShopRepository shops;
  late MockBookingRepository bookings;
  late FakeReminderScheduler reminders;
  final zh = l10nFor(const Locale('zh'));

  setUpAll(() async {
    await setUpWidgetTests();
    registerFallbackValue(DateTime(2026));
    registerFallbackValue(ShopDateTime.parse('2026-12-15T10:00:00+08:00'));
  });

  setUp(() {
    shops = MockShopRepository();
    bookings = MockBookingRepository();
    reminders = FakeReminderScheduler();
    when(() => shops.detail(1)).thenAnswer(
      (_) async => const ShopDetail(
        id: 1,
        name: '森日咖啡',
        description: '安靜的咖啡館',
        address: '台北市示範路一段 12 號',
        phone: '02-0000-0001',
        timezone: 'Asia/Taipei',
        slotMinutes: 60,
        businessHours: [BusinessHour(dayOfWeek: 2, openTime: '10:00:00', closeTime: '18:00:00')],
      ),
    );
    when(() => shops.availability(1, any())).thenAnswer(
      (_) async => Availability(
        shopId: 1,
        date: '2026-12-15',
        timezone: 'Asia/Taipei',
        closed: false,
        slots: [slot('2026-12-15T10:00:00+08:00', '2026-12-15T11:00:00+08:00')],
      ),
    );
  });

  testWidgets('if someone else books first, the user sees why and the slots reload', (tester) async {
    when(
      () => bookings.create(
        shopId: 1,
        startAt: any(named: 'startAt'),
        note: any(named: 'note'),
      ),
    ).thenThrow(const ApiException(statusCode: 409, code: ErrorCodes.slotAlreadyBooked));

    await pumpApp(
      tester,
      const ShopDetailPage(shopId: 1),
      overrides: [
        shopRepositoryProvider.overrideWithValue(shops),
        bookingRepositoryProvider.overrideWithValue(bookings),
        reminderSchedulerProvider.overrideWithValue(reminders),
      ],
    );

    await tester.tap(find.byKey(const Key('slot-10:00')));
    await tester.pump();
    final book = find.byKey(const Key('book-button'));
    await tester.ensureVisible(book);
    await tester.tap(book);
    await tester.pumpAndSettle();
    await tester.tap(find.text(zh.confirm)); // confirmation dialog
    await tester.pumpAndSettle();

    expect(find.text(zh.errorSlotAlreadyBooked), findsOneWidget);
    verify(() => shops.availability(1, any())).called(2); // first load + reload after the 409
    expect(tester.widget<FilledButton>(book).onPressed, isNull, reason: 'the stale selection was cleared');
    expect(reminders.scheduled, isEmpty);
  });

  testWidgets('cancelling the confirmation dialog sends nothing', (tester) async {
    await pumpApp(
      tester,
      const ShopDetailPage(shopId: 1),
      overrides: [
        shopRepositoryProvider.overrideWithValue(shops),
        bookingRepositoryProvider.overrideWithValue(bookings),
        reminderSchedulerProvider.overrideWithValue(reminders),
      ],
    );

    await tester.tap(find.byKey(const Key('slot-10:00')));
    await tester.pump();
    await tester.ensureVisible(find.byKey(const Key('book-button')));
    await tester.tap(find.byKey(const Key('book-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(zh.cancel));
    await tester.pumpAndSettle();

    verifyNever(
      () => bookings.create(
        shopId: any(named: 'shopId'),
        startAt: any(named: 'startAt'),
        note: any(named: 'note'),
      ),
    );
  });
}
