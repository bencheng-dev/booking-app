import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/bookings/domain/booking.dart';
import '../config/app_config.dart';

/// Text for one reminder; built by the caller so this service needs no localization.
typedef ReminderText = ({String title, String body});

/// Schedules a local notification [AppConfig.reminderLeadTime] before each upcoming booking.
///
/// Local (on-device) notifications were chosen over server push: no Firebase project or keys are needed, so
/// anyone can clone and run the app. The trade-off: if the shop cancels a booking, the phone only learns about it
/// at the next sync ([sync] runs whenever the booking list loads).
abstract interface class ReminderScheduler {
  Future<void> requestPermission();
  Future<void> schedule(Booking booking, ReminderText text);
  Future<void> cancel(int bookingId);
  Future<void> sync(List<Booking> upcoming, ReminderText Function(Booking) textFor);
  Future<void> cancelAll();
}

final reminderSchedulerProvider = Provider<ReminderScheduler>((ref) => LocalReminderScheduler.instance);

/// Which reminder times to schedule. Pure logic, so it is unit-tested without the plugin.
Map<int, DateTime> plannedReminders(
  List<Booking> bookings,
  DateTime now, {
  Duration lead = AppConfig.reminderLeadTime,
}) {
  return {
    for (final b in bookings)
      if (b.status == BookingStatus.confirmed && b.startAt.instant.subtract(lead).isAfter(now))
        b.id: b.startAt.instant.subtract(lead),
  };
}

class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler._();

  static final instance = LocalReminderScheduler._();
  final _plugin = FlutterLocalNotificationsPlugin();
  bool _ready = false;

  static const _details = NotificationDetails(
    android: AndroidNotificationDetails(
      'booking_reminders',
      'Booking reminders',
      importance: Importance.high,
      priority: Priority.high,
    ),
    iOS: DarwinNotificationDetails(),
  );

  /// Called once in main(). Permission is NOT asked here; it is asked after the first booking, when the user
  /// understands why the app wants to send notifications.
  Future<void> init() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
    _ready = true;
  }

  @override
  Future<void> requestPermission() async {
    if (!_ready) return;
    await _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>()?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  @override
  Future<void> schedule(Booking booking, ReminderText text) async {
    final at = plannedReminders([booking], DateTime.now().toUtc())[booking.id];
    if (!_ready || at == null) return;
    try {
      await _plugin.zonedSchedule(
        id: booking.id, // one reminder per booking; scheduling again replaces it
        scheduledDate: tz.TZDateTime.from(at, tz.UTC),
        notificationDetails: _details,
        // Inexact: needs no special "exact alarm" permission; a few minutes' delay is fine for a 1-hour reminder.
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        title: text.title,
        body: text.body,
      );
    } on Object catch (e) {
      debugPrint('Could not schedule reminder for booking ${booking.id}: $e');
    }
  }

  @override
  Future<void> cancel(int bookingId) async {
    if (_ready) await _plugin.cancel(id: bookingId);
  }

  /// Makes the scheduled reminders match the server's list of upcoming bookings.
  @override
  Future<void> sync(List<Booking> upcoming, ReminderText Function(Booking) textFor) async {
    if (!_ready) return;
    final wanted = plannedReminders(upcoming, DateTime.now().toUtc());
    final pending = await _plugin.pendingNotificationRequests();
    for (final p in pending) {
      if (!wanted.containsKey(p.id)) await _plugin.cancel(id: p.id);
    }
    for (final b in upcoming.where((b) => wanted.containsKey(b.id))) {
      await schedule(b, textFor(b));
    }
  }

  @override
  Future<void> cancelAll() async {
    if (_ready) await _plugin.cancelAll();
  }
}
