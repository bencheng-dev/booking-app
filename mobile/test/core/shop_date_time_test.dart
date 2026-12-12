import 'package:booking_app/core/time/shop_date_time.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps the shop\'s local time and the exact instant', () {
    final t = ShopDateTime.parse('2026-12-15T10:00:00+08:00');

    expect(t.instant, DateTime.utc(2026, 12, 15, 2));
    expect(t.wallClock.hour, 10, reason: 'a Taipei shop at 10:00 is shown as 10:00 on any phone');
    expect(t.wallClock.day, 15);
    expect(t.raw, '2026-12-15T10:00:00+08:00');
  });

  test('the same local time in Tokyo is one hour earlier than in Taipei', () {
    final taipei = ShopDateTime.parse('2026-12-15T10:00:00+08:00');
    final tokyo = ShopDateTime.parse('2026-12-15T10:00:00+09:00');

    expect(taipei.wallClock, tokyo.wallClock);
    expect(tokyo.instant, taipei.instant.subtract(const Duration(hours: 1)));
    expect(tokyo.compareTo(taipei), lessThan(0));
  });

  test('equality is by instant, whatever offset was used to write it', () {
    expect(ShopDateTime.parse('2026-12-15T10:00:00+08:00'), ShopDateTime.parse('2026-12-15T02:00:00Z'));
  });

  test('a time without an offset is rejected rather than guessed', () {
    expect(() => ShopDateTime.parse('2026-12-15T10:00:00'), throwsFormatException);
  });
}
