// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ShopSummary _$ShopSummaryFromJson(Map<String, dynamic> json) => _ShopSummary(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  description: json['description'] as String,
  address: json['address'] as String,
  timezone: json['timezone'] as String,
  slotMinutes: (json['slotMinutes'] as num).toInt(),
);

Map<String, dynamic> _$ShopSummaryToJson(_ShopSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'timezone': instance.timezone,
      'slotMinutes': instance.slotMinutes,
    };

_ShopPage _$ShopPageFromJson(Map<String, dynamic> json) => _ShopPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => ShopSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  page: (json['page'] as num).toInt(),
  totalPages: (json['totalPages'] as num).toInt(),
  totalElements: (json['totalElements'] as num).toInt(),
);

Map<String, dynamic> _$ShopPageToJson(_ShopPage instance) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'totalPages': instance.totalPages,
  'totalElements': instance.totalElements,
};

_BusinessHour _$BusinessHourFromJson(Map<String, dynamic> json) =>
    _BusinessHour(
      dayOfWeek: (json['dayOfWeek'] as num).toInt(),
      openTime: json['openTime'] as String,
      closeTime: json['closeTime'] as String,
    );

Map<String, dynamic> _$BusinessHourToJson(_BusinessHour instance) =>
    <String, dynamic>{
      'dayOfWeek': instance.dayOfWeek,
      'openTime': instance.openTime,
      'closeTime': instance.closeTime,
    };

_ShopDetail _$ShopDetailFromJson(Map<String, dynamic> json) => _ShopDetail(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  description: json['description'] as String,
  address: json['address'] as String,
  phone: json['phone'] as String,
  timezone: json['timezone'] as String,
  slotMinutes: (json['slotMinutes'] as num).toInt(),
  businessHours: (json['businessHours'] as List<dynamic>)
      .map((e) => BusinessHour.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ShopDetailToJson(_ShopDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'phone': instance.phone,
      'timezone': instance.timezone,
      'slotMinutes': instance.slotMinutes,
      'businessHours': instance.businessHours,
    };

_Slot _$SlotFromJson(Map<String, dynamic> json) => _Slot(
  startAt: const ShopDateTimeConverter().fromJson(json['startAt'] as String),
  endAt: const ShopDateTimeConverter().fromJson(json['endAt'] as String),
  available: json['available'] as bool,
);

Map<String, dynamic> _$SlotToJson(_Slot instance) => <String, dynamic>{
  'startAt': const ShopDateTimeConverter().toJson(instance.startAt),
  'endAt': const ShopDateTimeConverter().toJson(instance.endAt),
  'available': instance.available,
};

_Availability _$AvailabilityFromJson(Map<String, dynamic> json) =>
    _Availability(
      shopId: (json['shopId'] as num).toInt(),
      date: json['date'] as String,
      timezone: json['timezone'] as String,
      closed: json['closed'] as bool,
      slots: (json['slots'] as List<dynamic>)
          .map((e) => Slot.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AvailabilityToJson(_Availability instance) =>
    <String, dynamic>{
      'shopId': instance.shopId,
      'date': instance.date,
      'timezone': instance.timezone,
      'closed': instance.closed,
      'slots': instance.slots,
    };
