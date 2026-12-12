import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/notifications/reminder_service.dart';
import '../../shops/presentation/shop_providers.dart';
import '../data/booking_repository.dart';
import '../domain/booking.dart';

final myBookingsProvider = FutureProvider.autoDispose.family<List<Booking>, BookingScope>((ref, scope) async {
  final bookings = await ref.watch(bookingRepositoryProvider).mine(scope);
  if (scope == BookingScope.upcoming) {
    // Every time the upcoming list loads, make the phone's reminders match it. This is how a booking the shop
    // cancelled loses its reminder.
    final locale = currentAppLocale(ref);
    final l10n = lookupAppLocalizations(locale);
    final formats = Formats(intlLocaleFor(locale));
    unawaited(ref.read(reminderSchedulerProvider).sync(bookings, (b) => reminderTextFor(l10n, formats, b)));
  }
  return bookings;
});

final bookingDetailProvider = FutureProvider.autoDispose.family<Booking, int>(
  (ref, id) => ref.watch(bookingRepositoryProvider).get(id),
);

ReminderText reminderTextFor(AppLocalizations l10n, Formats formats, Booking b) =>
    (title: l10n.reminderTitle, body: l10n.reminderBody(b.shopName, formats.time(b.startAt.wallClock)));

/// Call after any booking is created, moved or cancelled. Every screen whose data depends on bookings is listed
/// here once, so a new screen can't be forgotten in one of the three places that change bookings.
void refreshAfterBookingChange(WidgetRef ref, {int? bookingId}) {
  ref.invalidate(availabilityProvider); // which slots are free
  ref.invalidate(myBookingsProvider); // the lists (also re-syncs reminders)
  if (bookingId != null) ref.invalidate(bookingDetailProvider(bookingId));
}
