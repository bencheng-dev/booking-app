// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Booking _$BookingFromJson(Map<String, dynamic> json) => _Booking(
  id: (json['id'] as num).toInt(),
  shopId: (json['shopId'] as num).toInt(),
  shopName: json['shopName'] as String,
  shopTimezone: json['shopTimezone'] as String,
  customerId: (json['customerId'] as num).toInt(),
  customerName: json['customerName'] as String,
  startAt: const ShopDateTimeConverter().fromJson(json['startAt'] as String),
  endAt: const ShopDateTimeConverter().fromJson(json['endAt'] as String),
  status: $enumDecode(_$BookingStatusEnumMap, json['status']),
  note: json['note'] as String,
  cancelledBy: $enumDecodeNullable(_$CancelledByEnumMap, json['cancelledBy']),
);

Map<String, dynamic> _$BookingToJson(_Booking instance) => <String, dynamic>{
  'id': instance.id,
  'shopId': instance.shopId,
  'shopName': instance.shopName,
  'shopTimezone': instance.shopTimezone,
  'customerId': instance.customerId,
  'customerName': instance.customerName,
  'startAt': const ShopDateTimeConverter().toJson(instance.startAt),
  'endAt': const ShopDateTimeConverter().toJson(instance.endAt),
  'status': _$BookingStatusEnumMap[instance.status]!,
  'note': instance.note,
  'cancelledBy': _$CancelledByEnumMap[instance.cancelledBy],
};

const _$BookingStatusEnumMap = {
  BookingStatus.confirmed: 'CONFIRMED',
  BookingStatus.cancelled: 'CANCELLED',
};

const _$CancelledByEnumMap = {
  CancelledBy.customer: 'CUSTOMER',
  CancelledBy.owner: 'OWNER',
};
