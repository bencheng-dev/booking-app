import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/time/shop_date_time.dart';

part 'shop_models.freezed.dart';
part 'shop_models.g.dart';

@freezed
abstract class ShopSummary with _$ShopSummary {
  const factory ShopSummary({
    required int id,
    required String name,
    required String description,
    required String address,
    required String timezone,
    required int slotMinutes,
  }) = _ShopSummary;

  factory ShopSummary.fromJson(Map<String, dynamic> json) => _$ShopSummaryFromJson(json);
}

@freezed
abstract class ShopPage with _$ShopPage {
  const factory ShopPage({
    required List<ShopSummary> items,
    required int page,
    required int totalPages,
    required int totalElements,
  }) = _ShopPage;

  factory ShopPage.fromJson(Map<String, dynamic> json) => _$ShopPageFromJson(json);
}

/// One weekday's opening hours. dayOfWeek: 1 = Monday ... 7 = Sunday. Times are "HH:mm" or "HH:mm:ss".
@freezed
abstract class BusinessHour with _$BusinessHour {
  const factory BusinessHour({
    required int dayOfWeek,
    required String openTime,
    required String closeTime,
  }) = _BusinessHour;

  factory BusinessHour.fromJson(Map<String, dynamic> json) => _$BusinessHourFromJson(json);
}

@freezed
abstract class ShopDetail with _$ShopDetail {
  const factory ShopDetail({
    required int id,
    required String name,
    required String description,
    required String address,
    required String phone,
    required String timezone,
    required int slotMinutes,
    required List<BusinessHour> businessHours,
  }) = _ShopDetail;

  factory ShopDetail.fromJson(Map<String, dynamic> json) => _$ShopDetailFromJson(json);
}

@freezed
abstract class Slot with _$Slot {
  const factory Slot({
    @ShopDateTimeConverter() required ShopDateTime startAt,
    @ShopDateTimeConverter() required ShopDateTime endAt,
    required bool available,
  }) = _Slot;

  factory Slot.fromJson(Map<String, dynamic> json) => _$SlotFromJson(json);
}

@freezed
abstract class Availability with _$Availability {
  const factory Availability({
    required int shopId,
    required String date,
    required String timezone,
    required bool closed,
    required List<Slot> slots,
  }) = _Availability;

  factory Availability.fromJson(Map<String, dynamic> json) => _$AvailabilityFromJson(json);
}
