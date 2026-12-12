import 'package:booking_app/core/notifications/reminder_service.dart';
import 'package:booking_app/core/storage/token_storage.dart';
import 'package:booking_app/core/time/shop_date_time.dart';
import 'package:booking_app/features/auth/domain/auth_models.dart';
import 'package:booking_app/features/bookings/domain/booking.dart';
import 'package:booking_app/features/shops/domain/shop_models.dart';

/// Keeps the session in memory instead of the platform's secure storage.
class MemoryTokenStorage implements TokenStorage {
  MemoryTokenStorage([this.session]);

  AuthSession? session;

  @override
  Future<AuthSession?> read() async => session;

  @override
  Future<void> write(AuthSession value) async => session = value;

  @override
  Future<void> clear() async => session = null;
}

/// Records what would have been scheduled, without touching the notifications plugin.
class FakeReminderScheduler implements ReminderScheduler {
  final scheduled = <int>[];
  final cancelled = <int>[];
  int permissionRequests = 0;
  List<Booking>? lastSync;

  @override
  Future<void> requestPermission() async => permissionRequests++;

  @override
  Future<void> schedule(Booking booking, ReminderText text) async => scheduled.add(booking.id);

  @override
  Future<void> cancel(int bookingId) async => cancelled.add(bookingId);

  @override
  Future<void> sync(List<Booking> upcoming, ReminderText Function(Booking) textFor) async => lastSync = upcoming;

  @override
  Future<void> cancelAll() async {}
}

const testUser = User(id: 1, email: 'a@example.com', displayName: '王小明', role: UserRole.customer, locale: 'zh-TW');

AuthSession session({String access = 'access-1', String refresh = 'refresh-1', User user = testUser}) =>
    AuthSession(accessToken: access, refreshToken: refresh, user: user);

Booking booking({
  int id = 1,
  String start = '2026-12-15T10:00:00+08:00',
  String end = '2026-12-15T11:00:00+08:00',
  BookingStatus status = BookingStatus.confirmed,
  String shopName = '森日咖啡',
}) =>
    Booking(
      id: id,
      shopId: 1,
      shopName: shopName,
      shopTimezone: 'Asia/Taipei',
      customerId: 1,
      customerName: '王小明',
      startAt: ShopDateTime.parse(start),
      endAt: ShopDateTime.parse(end),
      status: status,
      note: '',
    );

Slot slot(String start, String end, {bool available = true}) =>
    Slot(startAt: ShopDateTime.parse(start), endAt: ShopDateTime.parse(end), available: available);
