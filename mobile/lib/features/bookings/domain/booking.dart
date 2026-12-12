import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/time/shop_date_time.dart';

part 'booking.freezed.dart';
part 'booking.g.dart';

enum BookingStatus {
  @JsonValue('CONFIRMED')
  confirmed,
  @JsonValue('CANCELLED')
  cancelled,
}

enum CancelledBy {
  @JsonValue('CUSTOMER')
  customer,
  @JsonValue('OWNER')
  owner,
}

enum BookingScope { upcoming, past }

@freezed
abstract class Booking with _$Booking {
  const Booking._();

  const factory Booking({
    required int id,
    required int shopId,
    required String shopName,
    required String shopTimezone,
    required int customerId,
    required String customerName,
    @ShopDateTimeConverter() required ShopDateTime startAt,
    @ShopDateTimeConverter() required ShopDateTime endAt,
    required BookingStatus status,
    required String note,
    CancelledBy? cancelledBy,
  }) = _Booking;

  factory Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);

  /// Same rule as the backend: only confirmed bookings that haven't started can be cancelled or moved.
  /// The backend still decides; this only hides buttons that would fail anyway.
  bool isModifiable(DateTime now) => status == BookingStatus.confirmed && startAt.isAfter(now);
}
