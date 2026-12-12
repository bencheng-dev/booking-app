import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/shop_repository.dart';
import '../domain/shop_models.dart';

// autoDispose: data is dropped when no screen uses it, so returning to a screen shows fresh data.

final shopSearchProvider = FutureProvider.autoDispose.family<ShopPage, String>(
  (ref, keyword) => ref.watch(shopRepositoryProvider).search(keyword: keyword),
);

final shopDetailProvider = FutureProvider.autoDispose.family<ShopDetail, int>(
  (ref, shopId) => ref.watch(shopRepositoryProvider).detail(shopId),
);

typedef AvailabilityKey = ({int shopId, DateTime date});

final availabilityProvider = FutureProvider.autoDispose.family<Availability, AvailabilityKey>(
  (ref, key) => ref.watch(shopRepositoryProvider).availability(key.shopId, key.date),
);
