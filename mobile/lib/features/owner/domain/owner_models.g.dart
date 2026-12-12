// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'owner_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClosedDate _$ClosedDateFromJson(Map<String, dynamic> json) =>
    _ClosedDate(date: json['date'] as String, reason: json['reason'] as String);

Map<String, dynamic> _$ClosedDateToJson(_ClosedDate instance) =>
    <String, dynamic>{'date': instance.date, 'reason': instance.reason};

_ShopInput _$ShopInputFromJson(Map<String, dynamic> json) => _ShopInput(
  name: json['name'] as String,
  description: json['description'] as String,
  address: json['address'] as String,
  phone: json['phone'] as String,
  timezone: json['timezone'] as String,
  slotMinutes: (json['slotMinutes'] as num).toInt(),
);

Map<String, dynamic> _$ShopInputToJson(_ShopInput instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'address': instance.address,
      'phone': instance.phone,
      'timezone': instance.timezone,
      'slotMinutes': instance.slotMinutes,
    };
