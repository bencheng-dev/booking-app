import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../bookings/domain/booking.dart';
import '../../shops/domain/shop_models.dart';
import '../data/owner_repository.dart';
import '../domain/owner_models.dart';

/// The owner's shop, or null if they haven't created one yet.
final ownerShopProvider = FutureProvider.autoDispose<ShopDetail?>((ref) async {
  try {
    return await ref.watch(ownerRepositoryProvider).myShop();
  } on ApiException catch (e) {
    if (e.code == ErrorCodes.shopNotFound) return null;
    rethrow;
  }
});

final ownerBookingsProvider = FutureProvider.autoDispose.family<List<Booking>, DateTime>(
  (ref, date) => ref.watch(ownerRepositoryProvider).bookingsOn(date),
);

final closedDatesProvider = FutureProvider.autoDispose<List<ClosedDate>>(
  (ref) => ref.watch(ownerRepositoryProvider).closedDates(),
);
