import 'package:booking_app/core/notifications/reminder_service.dart';
import 'package:booking_app/features/bookings/domain/booking.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fakes.dart';

void main() {
  final now = DateTime.utc(2026, 12, 15, 0); // 08:00 in Taipei

  test('a reminder is planned one hour before each confirmed future booking', () {
    final plan = plannedReminders([booking(id: 7, start: '2026-12-15T10:00:00+08:00')], now);

    expect(plan, {7: DateTime.utc(2026, 12, 15, 1)}); // 09:00 Taipei
  });

  test('cancelled bookings and bookings starting within the hour get no reminder', () {
    final plan = plannedReminders([
      booking(id: 1, start: '2026-12-15T10:00:00+08:00', status: BookingStatus.cancelled),
      booking(id: 2, start: '2026-12-15T08:30:00+08:00', end: '2026-12-15T09:30:00+08:00'),
      booking(id: 3, start: '2026-12-16T10:00:00+08:00', end: '2026-12-16T11:00:00+08:00'),
    ], now);

    expect(plan.keys, [3]);
  });
}
