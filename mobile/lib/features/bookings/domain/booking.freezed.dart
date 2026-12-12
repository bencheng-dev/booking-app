// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Booking {

 int get id; int get shopId; String get shopName; String get shopTimezone; int get customerId; String get customerName;@ShopDateTimeConverter() ShopDateTime get startAt;@ShopDateTimeConverter() ShopDateTime get endAt; BookingStatus get status; String get note; CancelledBy? get cancelledBy;
/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingCopyWith<Booking> get copyWith => _$BookingCopyWithImpl<Booking>(this as Booking, _$identity);

  /// Serializes this Booking to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Booking;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Booking&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.shopId, _this.shopId) || other.shopId == _this.shopId)&&(identical(other.shopName, _this.shopName) || other.shopName == _this.shopName)&&(identical(other.shopTimezone, _this.shopTimezone) || other.shopTimezone == _this.shopTimezone)&&(identical(other.customerId, _this.customerId) || other.customerId == _this.customerId)&&(identical(other.customerName, _this.customerName) || other.customerName == _this.customerName)&&(identical(other.startAt, _this.startAt) || other.startAt == _this.startAt)&&(identical(other.endAt, _this.endAt) || other.endAt == _this.endAt)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.cancelledBy, _this.cancelledBy) || other.cancelledBy == _this.cancelledBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Booking;
  return Object.hash(runtimeType,_this.id,_this.shopId,_this.shopName,_this.shopTimezone,_this.customerId,_this.customerName,_this.startAt,_this.endAt,_this.status,_this.note,_this.cancelledBy);
}

@override
String toString() {
  final _this = this as Booking;
  return 'Booking(id: ${_this.id}, shopId: ${_this.shopId}, shopName: ${_this.shopName}, shopTimezone: ${_this.shopTimezone}, customerId: ${_this.customerId}, customerName: ${_this.customerName}, startAt: ${_this.startAt}, endAt: ${_this.endAt}, status: ${_this.status}, note: ${_this.note}, cancelledBy: ${_this.cancelledBy})';
}


}

/// @nodoc
abstract mixin class $BookingCopyWith<$Res>  {
  factory $BookingCopyWith(Booking value, $Res Function(Booking) _then) = _$BookingCopyWithImpl;
@useResult
$Res call({
 int id, int shopId, String shopName, String shopTimezone, int customerId, String customerName,@ShopDateTimeConverter() ShopDateTime startAt,@ShopDateTimeConverter() ShopDateTime endAt, BookingStatus status, String note, CancelledBy? cancelledBy
});




}
/// @nodoc
class _$BookingCopyWithImpl<$Res>
    implements $BookingCopyWith<$Res> {
  _$BookingCopyWithImpl(this._self, this._then);

  final Booking _self;
  final $Res Function(Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? shopId = null,Object? shopName = null,Object? shopTimezone = null,Object? customerId = null,Object? customerName = null,Object? startAt = null,Object? endAt = null,Object? status = null,Object? note = null,Object? cancelledBy = freezed,}) {
  return _then(Booking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,shopId: null == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as int,shopName: null == shopName ? _self.shopName : shopName // ignore: cast_nullable_to_non_nullable
as String,shopTimezone: null == shopTimezone ? _self.shopTimezone : shopTimezone // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as int,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as ShopDateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as ShopDateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,cancelledBy: freezed == cancelledBy ? _self.cancelledBy : cancelledBy // ignore: cast_nullable_to_non_nullable
as CancelledBy?,
  ));
}

}


/// Adds pattern-matching-related methods to [Booking].
extension BookingPatterns on Booking {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Booking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Booking value)  $default,){
final _that = this;
switch (_that) {
case _Booking():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Booking value)?  $default,){
final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int shopId,  String shopName,  String shopTimezone,  int customerId,  String customerName, @ShopDateTimeConverter()  ShopDateTime startAt, @ShopDateTimeConverter()  ShopDateTime endAt,  BookingStatus status,  String note,  CancelledBy? cancelledBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.shopId,_that.shopName,_that.shopTimezone,_that.customerId,_that.customerName,_that.startAt,_that.endAt,_that.status,_that.note,_that.cancelledBy);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int shopId,  String shopName,  String shopTimezone,  int customerId,  String customerName, @ShopDateTimeConverter()  ShopDateTime startAt, @ShopDateTimeConverter()  ShopDateTime endAt,  BookingStatus status,  String note,  CancelledBy? cancelledBy)  $default,) {final _that = this;
switch (_that) {
case _Booking():
return $default(_that.id,_that.shopId,_that.shopName,_that.shopTimezone,_that.customerId,_that.customerName,_that.startAt,_that.endAt,_that.status,_that.note,_that.cancelledBy);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int shopId,  String shopName,  String shopTimezone,  int customerId,  String customerName, @ShopDateTimeConverter()  ShopDateTime startAt, @ShopDateTimeConverter()  ShopDateTime endAt,  BookingStatus status,  String note,  CancelledBy? cancelledBy)?  $default,) {final _that = this;
switch (_that) {
case _Booking() when $default != null:
return $default(_that.id,_that.shopId,_that.shopName,_that.shopTimezone,_that.customerId,_that.customerName,_that.startAt,_that.endAt,_that.status,_that.note,_that.cancelledBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Booking extends Booking {
  const _Booking({required this.id, required this.shopId, required this.shopName, required this.shopTimezone, required this.customerId, required this.customerName, @ShopDateTimeConverter() required this.startAt, @ShopDateTimeConverter() required this.endAt, required this.status, required this.note, this.cancelledBy}): super._();
  factory _Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);

@override final  int id;
@override final  int shopId;
@override final  String shopName;
@override final  String shopTimezone;
@override final  int customerId;
@override final  String customerName;
@override@ShopDateTimeConverter() final  ShopDateTime startAt;
@override@ShopDateTimeConverter() final  ShopDateTime endAt;
@override final  BookingStatus status;
@override final  String note;
@override final  CancelledBy? cancelledBy;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingCopyWith<_Booking> get copyWith => __$BookingCopyWithImpl<_Booking>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Booking&&(identical(other.id, id) || other.id == id)&&(identical(other.shopId, shopId) || other.shopId == shopId)&&(identical(other.shopName, shopName) || other.shopName == shopName)&&(identical(other.shopTimezone, shopTimezone) || other.shopTimezone == shopTimezone)&&(identical(other.customerId, customerId) || other.customerId == customerId)&&(identical(other.customerName, customerName) || other.customerName == customerName)&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.note, note) || other.note == note)&&(identical(other.cancelledBy, cancelledBy) || other.cancelledBy == cancelledBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,shopId,shopName,shopTimezone,customerId,customerName,startAt,endAt,status,note,cancelledBy);
}

@override
String toString() {
    return 'Booking(id: $id, shopId: $shopId, shopName: $shopName, shopTimezone: $shopTimezone, customerId: $customerId, customerName: $customerName, startAt: $startAt, endAt: $endAt, status: $status, note: $note, cancelledBy: $cancelledBy)';
}


}

/// @nodoc
abstract mixin class _$BookingCopyWith<$Res> implements $BookingCopyWith<$Res> {
  factory _$BookingCopyWith(_Booking value, $Res Function(_Booking) _then) = __$BookingCopyWithImpl;
@override @useResult
$Res call({
 int id, int shopId, String shopName, String shopTimezone, int customerId, String customerName,@ShopDateTimeConverter() ShopDateTime startAt,@ShopDateTimeConverter() ShopDateTime endAt, BookingStatus status, String note, CancelledBy? cancelledBy
});




}
/// @nodoc
class __$BookingCopyWithImpl<$Res>
    implements _$BookingCopyWith<$Res> {
  __$BookingCopyWithImpl(this._self, this._then);

  final _Booking _self;
  final $Res Function(_Booking) _then;

/// Create a copy of Booking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? shopId = null,Object? shopName = null,Object? shopTimezone = null,Object? customerId = null,Object? customerName = null,Object? startAt = null,Object? endAt = null,Object? status = null,Object? note = null,Object? cancelledBy = freezed,}) {
  return _then(_Booking(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,shopId: null == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as int,shopName: null == shopName ? _self.shopName : shopName // ignore: cast_nullable_to_non_nullable
as String,shopTimezone: null == shopTimezone ? _self.shopTimezone : shopTimezone // ignore: cast_nullable_to_non_nullable
as String,customerId: null == customerId ? _self.customerId : customerId // ignore: cast_nullable_to_non_nullable
as int,customerName: null == customerName ? _self.customerName : customerName // ignore: cast_nullable_to_non_nullable
as String,startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as ShopDateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as ShopDateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BookingStatus,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,cancelledBy: freezed == cancelledBy ? _self.cancelledBy : cancelledBy // ignore: cast_nullable_to_non_nullable
as CancelledBy?,
  ));
}


}

// dart format on
