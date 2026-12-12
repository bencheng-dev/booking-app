import 'package:booking_app/features/bookings/domain/booking.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final json = {
    'id': 4,
    'shopId': 1,
    'shopName': '森日咖啡',
    'shopTimezone': 'Asia/Taipei',
    'customerId': 1,
    'customerName': '王小明',
    'startAt': '2026-12-15T10:00:00+08:00',
    'endAt': '2026-12-15T11:00:00+08:00',
    'status': 'CANCELLED',
    'note': '靠窗',
    'cancelledBy': 'OWNER',
  };

  test('parses the backend\'s booking JSON', () {
    final b = Booking.fromJson(json);

    expect(b.status, BookingStatus.cancelled);
    expect(b.cancelledBy, CancelledBy.owner);
    expect(b.startAt.wallClock.hour, 10);
  });

  test('only confirmed bookings that have not started can be changed', () {
    final confirmed = Booking.fromJson({...json, 'status': 'CONFIRMED', 'cancelledBy': null});
    final before = DateTime.utc(2026, 12, 15, 1, 59);
    final atStart = DateTime.utc(2026, 12, 15, 2);

    expect(confirmed.isModifiable(before), isTrue);
    expect(confirmed.isModifiable(atStart), isFalse);
    expect(Booking.fromJson(json).isModifiable(before), isFalse);
  });
}
