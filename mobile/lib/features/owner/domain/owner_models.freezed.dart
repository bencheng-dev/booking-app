// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'owner_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ClosedDate {

 String get date; String get reason;
/// Create a copy of ClosedDate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClosedDateCopyWith<ClosedDate> get copyWith => _$ClosedDateCopyWithImpl<ClosedDate>(this as ClosedDate, _$identity);

  /// Serializes this ClosedDate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ClosedDate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClosedDate&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ClosedDate;
  return Object.hash(runtimeType,_this.date,_this.reason);
}

@override
String toString() {
  final _this = this as ClosedDate;
  return 'ClosedDate(date: ${_this.date}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ClosedDateCopyWith<$Res>  {
  factory $ClosedDateCopyWith(ClosedDate value, $Res Function(ClosedDate) _then) = _$ClosedDateCopyWithImpl;
@useResult
$Res call({
 String date, String reason
});




}
/// @nodoc
class _$ClosedDateCopyWithImpl<$Res>
    implements $ClosedDateCopyWith<$Res> {
  _$ClosedDateCopyWithImpl(this._self, this._then);

  final ClosedDate _self;
  final $Res Function(ClosedDate) _then;

/// Create a copy of ClosedDate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? reason = null,}) {
  return _then(ClosedDate(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ClosedDate].
extension ClosedDatePatterns on ClosedDate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ClosedDate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ClosedDate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ClosedDate value)  $default,){
final _that = this;
switch (_that) {
case _ClosedDate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ClosedDate value)?  $default,){
final _that = this;
switch (_that) {
case _ClosedDate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ClosedDate() when $default != null:
return $default(_that.date,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  String reason)  $default,) {final _that = this;
switch (_that) {
case _ClosedDate():
return $default(_that.date,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _ClosedDate() when $default != null:
return $default(_that.date,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ClosedDate implements ClosedDate {
  const _ClosedDate({required this.date, required this.reason});
  factory _ClosedDate.fromJson(Map<String, dynamic> json) => _$ClosedDateFromJson(json);

@override final  String date;
@override final  String reason;

/// Create a copy of ClosedDate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ClosedDateCopyWith<_ClosedDate> get copyWith => __$ClosedDateCopyWithImpl<_ClosedDate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClosedDateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ClosedDate&&(identical(other.date, date) || other.date == date)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,reason);
}

@override
String toString() {
    return 'ClosedDate(date: $date, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ClosedDateCopyWith<$Res> implements $ClosedDateCopyWith<$Res> {
  factory _$ClosedDateCopyWith(_ClosedDate value, $Res Function(_ClosedDate) _then) = __$ClosedDateCopyWithImpl;
@override @useResult
$Res call({
 String date, String reason
});




}
/// @nodoc
class __$ClosedDateCopyWithImpl<$Res>
    implements _$ClosedDateCopyWith<$Res> {
  __$ClosedDateCopyWithImpl(this._self, this._then);

  final _ClosedDate _self;
  final $Res Function(_ClosedDate) _then;

/// Create a copy of ClosedDate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? reason = null,}) {
  return _then(_ClosedDate(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ShopInput {

 String get name; String get description; String get address; String get phone; String get timezone; int get slotMinutes;
/// Create a copy of ShopInput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopInputCopyWith<ShopInput> get copyWith => _$ShopInputCopyWithImpl<ShopInput>(this as ShopInput, _$identity);

  /// Serializes this ShopInput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShopInput;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopInput&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.slotMinutes, _this.slotMinutes) || other.slotMinutes == _this.slotMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShopInput;
  return Object.hash(runtimeType,_this.name,_this.description,_this.address,_this.phone,_this.timezone,_this.slotMinutes);
}

@override
String toString() {
  final _this = this as ShopInput;
  return 'ShopInput(name: ${_this.name}, description: ${_this.description}, address: ${_this.address}, phone: ${_this.phone}, timezone: ${_this.timezone}, slotMinutes: ${_this.slotMinutes})';
}


}

/// @nodoc
abstract mixin class $ShopInputCopyWith<$Res>  {
  factory $ShopInputCopyWith(ShopInput value, $Res Function(ShopInput) _then) = _$ShopInputCopyWithImpl;
@useResult
$Res call({
 String name, String description, String address, String phone, String timezone, int slotMinutes
});




}
/// @nodoc
class _$ShopInputCopyWithImpl<$Res>
    implements $ShopInputCopyWith<$Res> {
  _$ShopInputCopyWithImpl(this._self, this._then);

  final ShopInput _self;
  final $Res Function(ShopInput) _then;

/// Create a copy of ShopInput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? address = null,Object? phone = null,Object? timezone = null,Object? slotMinutes = null,}) {
  return _then(ShopInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,slotMinutes: null == slotMinutes ? _self.slotMinutes : slotMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopInput].
extension ShopInputPatterns on ShopInput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopInput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopInput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopInput value)  $default,){
final _that = this;
switch (_that) {
case _ShopInput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopInput value)?  $default,){
final _that = this;
switch (_that) {
case _ShopInput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String address,  String phone,  String timezone,  int slotMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopInput() when $default != null:
return $default(_that.name,_that.description,_that.address,_that.phone,_that.timezone,_that.slotMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String address,  String phone,  String timezone,  int slotMinutes)  $default,) {final _that = this;
switch (_that) {
case _ShopInput():
return $default(_that.name,_that.description,_that.address,_that.phone,_that.timezone,_that.slotMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String address,  String phone,  String timezone,  int slotMinutes)?  $default,) {final _that = this;
switch (_that) {
case _ShopInput() when $default != null:
return $default(_that.name,_that.description,_that.address,_that.phone,_that.timezone,_that.slotMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopInput implements ShopInput {
  const _ShopInput({required this.name, required this.description, required this.address, required this.phone, required this.timezone, required this.slotMinutes});
  factory _ShopInput.fromJson(Map<String, dynamic> json) => _$ShopInputFromJson(json);

@override final  String name;
@override final  String description;
@override final  String address;
@override final  String phone;
@override final  String timezone;
@override final  int slotMinutes;

/// Create a copy of ShopInput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopInputCopyWith<_ShopInput> get copyWith => __$ShopInputCopyWithImpl<_ShopInput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopInputToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopInput&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.slotMinutes, slotMinutes) || other.slotMinutes == slotMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,address,phone,timezone,slotMinutes);
}

@override
String toString() {
    return 'ShopInput(name: $name, description: $description, address: $address, phone: $phone, timezone: $timezone, slotMinutes: $slotMinutes)';
}


}

/// @nodoc
abstract mixin class _$ShopInputCopyWith<$Res> implements $ShopInputCopyWith<$Res> {
  factory _$ShopInputCopyWith(_ShopInput value, $Res Function(_ShopInput) _then) = __$ShopInputCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String address, String phone, String timezone, int slotMinutes
});




}
/// @nodoc
class __$ShopInputCopyWithImpl<$Res>
    implements _$ShopInputCopyWith<$Res> {
  __$ShopInputCopyWithImpl(this._self, this._then);

  final _ShopInput _self;
  final $Res Function(_ShopInput) _then;

/// Create a copy of ShopInput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? address = null,Object? phone = null,Object? timezone = null,Object? slotMinutes = null,}) {
  return _then(_ShopInput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,slotMinutes: null == slotMinutes ? _self.slotMinutes : slotMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
