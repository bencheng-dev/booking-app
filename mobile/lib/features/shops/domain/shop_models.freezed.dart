// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shop_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ShopSummary {

 int get id; String get name; String get description; String get address; String get timezone; int get slotMinutes;
/// Create a copy of ShopSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopSummaryCopyWith<ShopSummary> get copyWith => _$ShopSummaryCopyWithImpl<ShopSummary>(this as ShopSummary, _$identity);

  /// Serializes this ShopSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShopSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.slotMinutes, _this.slotMinutes) || other.slotMinutes == _this.slotMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShopSummary;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.address,_this.timezone,_this.slotMinutes);
}

@override
String toString() {
  final _this = this as ShopSummary;
  return 'ShopSummary(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, address: ${_this.address}, timezone: ${_this.timezone}, slotMinutes: ${_this.slotMinutes})';
}


}

/// @nodoc
abstract mixin class $ShopSummaryCopyWith<$Res>  {
  factory $ShopSummaryCopyWith(ShopSummary value, $Res Function(ShopSummary) _then) = _$ShopSummaryCopyWithImpl;
@useResult
$Res call({
 int id, String name, String description, String address, String timezone, int slotMinutes
});




}
/// @nodoc
class _$ShopSummaryCopyWithImpl<$Res>
    implements $ShopSummaryCopyWith<$Res> {
  _$ShopSummaryCopyWithImpl(this._self, this._then);

  final ShopSummary _self;
  final $Res Function(ShopSummary) _then;

/// Create a copy of ShopSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? address = null,Object? timezone = null,Object? slotMinutes = null,}) {
  return _then(ShopSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,slotMinutes: null == slotMinutes ? _self.slotMinutes : slotMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopSummary].
extension ShopSummaryPatterns on ShopSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopSummary value)  $default,){
final _that = this;
switch (_that) {
case _ShopSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ShopSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String description,  String address,  String timezone,  int slotMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopSummary() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.address,_that.timezone,_that.slotMinutes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String description,  String address,  String timezone,  int slotMinutes)  $default,) {final _that = this;
switch (_that) {
case _ShopSummary():
return $default(_that.id,_that.name,_that.description,_that.address,_that.timezone,_that.slotMinutes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String description,  String address,  String timezone,  int slotMinutes)?  $default,) {final _that = this;
switch (_that) {
case _ShopSummary() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.address,_that.timezone,_that.slotMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopSummary implements ShopSummary {
  const _ShopSummary({required this.id, required this.name, required this.description, required this.address, required this.timezone, required this.slotMinutes});
  factory _ShopSummary.fromJson(Map<String, dynamic> json) => _$ShopSummaryFromJson(json);

@override final  int id;
@override final  String name;
@override final  String description;
@override final  String address;
@override final  String timezone;
@override final  int slotMinutes;

/// Create a copy of ShopSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopSummaryCopyWith<_ShopSummary> get copyWith => __$ShopSummaryCopyWithImpl<_ShopSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.slotMinutes, slotMinutes) || other.slotMinutes == slotMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,address,timezone,slotMinutes);
}

@override
String toString() {
    return 'ShopSummary(id: $id, name: $name, description: $description, address: $address, timezone: $timezone, slotMinutes: $slotMinutes)';
}


}

/// @nodoc
abstract mixin class _$ShopSummaryCopyWith<$Res> implements $ShopSummaryCopyWith<$Res> {
  factory _$ShopSummaryCopyWith(_ShopSummary value, $Res Function(_ShopSummary) _then) = __$ShopSummaryCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String description, String address, String timezone, int slotMinutes
});




}
/// @nodoc
class __$ShopSummaryCopyWithImpl<$Res>
    implements _$ShopSummaryCopyWith<$Res> {
  __$ShopSummaryCopyWithImpl(this._self, this._then);

  final _ShopSummary _self;
  final $Res Function(_ShopSummary) _then;

/// Create a copy of ShopSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? address = null,Object? timezone = null,Object? slotMinutes = null,}) {
  return _then(_ShopSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,slotMinutes: null == slotMinutes ? _self.slotMinutes : slotMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ShopPage {

 List<ShopSummary> get items; int get page; int get totalPages; int get totalElements;
/// Create a copy of ShopPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopPageCopyWith<ShopPage> get copyWith => _$ShopPageCopyWithImpl<ShopPage>(this as ShopPage, _$identity);

  /// Serializes this ShopPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShopPage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopPage&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.totalPages, _this.totalPages) || other.totalPages == _this.totalPages)&&(identical(other.totalElements, _this.totalElements) || other.totalElements == _this.totalElements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShopPage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),_this.page,_this.totalPages,_this.totalElements);
}

@override
String toString() {
  final _this = this as ShopPage;
  return 'ShopPage(items: ${_this.items}, page: ${_this.page}, totalPages: ${_this.totalPages}, totalElements: ${_this.totalElements})';
}


}

/// @nodoc
abstract mixin class $ShopPageCopyWith<$Res>  {
  factory $ShopPageCopyWith(ShopPage value, $Res Function(ShopPage) _then) = _$ShopPageCopyWithImpl;
@useResult
$Res call({
 List<ShopSummary> items, int page, int totalPages, int totalElements
});




}
/// @nodoc
class _$ShopPageCopyWithImpl<$Res>
    implements $ShopPageCopyWith<$Res> {
  _$ShopPageCopyWithImpl(this._self, this._then);

  final ShopPage _self;
  final $Res Function(ShopPage) _then;

/// Create a copy of ShopPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? totalPages = null,Object? totalElements = null,}) {
  return _then(ShopPage(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ShopSummary>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopPage].
extension ShopPagePatterns on ShopPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopPage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopPage value)  $default,){
final _that = this;
switch (_that) {
case _ShopPage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopPage value)?  $default,){
final _that = this;
switch (_that) {
case _ShopPage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ShopSummary> items,  int page,  int totalPages,  int totalElements)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopPage() when $default != null:
return $default(_that.items,_that.page,_that.totalPages,_that.totalElements);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ShopSummary> items,  int page,  int totalPages,  int totalElements)  $default,) {final _that = this;
switch (_that) {
case _ShopPage():
return $default(_that.items,_that.page,_that.totalPages,_that.totalElements);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ShopSummary> items,  int page,  int totalPages,  int totalElements)?  $default,) {final _that = this;
switch (_that) {
case _ShopPage() when $default != null:
return $default(_that.items,_that.page,_that.totalPages,_that.totalElements);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopPage implements ShopPage {
  const _ShopPage({required  List<ShopSummary> items, required this.page, required this.totalPages, required this.totalElements}): _items = items;
  factory _ShopPage.fromJson(Map<String, dynamic> json) => _$ShopPageFromJson(json);

 final  List<ShopSummary> _items;
@override List<ShopSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int page;
@override final  int totalPages;
@override final  int totalElements;

/// Create a copy of ShopPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopPageCopyWith<_ShopPage> get copyWith => __$ShopPageCopyWithImpl<_ShopPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopPageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopPage&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,totalPages,totalElements);
}

@override
String toString() {
    return 'ShopPage(items: $items, page: $page, totalPages: $totalPages, totalElements: $totalElements)';
}


}

/// @nodoc
abstract mixin class _$ShopPageCopyWith<$Res> implements $ShopPageCopyWith<$Res> {
  factory _$ShopPageCopyWith(_ShopPage value, $Res Function(_ShopPage) _then) = __$ShopPageCopyWithImpl;
@override @useResult
$Res call({
 List<ShopSummary> items, int page, int totalPages, int totalElements
});




}
/// @nodoc
class __$ShopPageCopyWithImpl<$Res>
    implements _$ShopPageCopyWith<$Res> {
  __$ShopPageCopyWithImpl(this._self, this._then);

  final _ShopPage _self;
  final $Res Function(_ShopPage) _then;

/// Create a copy of ShopPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? totalPages = null,Object? totalElements = null,}) {
  return _then(_ShopPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ShopSummary>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$BusinessHour {

 int get dayOfWeek; String get openTime; String get closeTime;
/// Create a copy of BusinessHour
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BusinessHourCopyWith<BusinessHour> get copyWith => _$BusinessHourCopyWithImpl<BusinessHour>(this as BusinessHour, _$identity);

  /// Serializes this BusinessHour to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BusinessHour;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BusinessHour&&(identical(other.dayOfWeek, _this.dayOfWeek) || other.dayOfWeek == _this.dayOfWeek)&&(identical(other.openTime, _this.openTime) || other.openTime == _this.openTime)&&(identical(other.closeTime, _this.closeTime) || other.closeTime == _this.closeTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BusinessHour;
  return Object.hash(runtimeType,_this.dayOfWeek,_this.openTime,_this.closeTime);
}

@override
String toString() {
  final _this = this as BusinessHour;
  return 'BusinessHour(dayOfWeek: ${_this.dayOfWeek}, openTime: ${_this.openTime}, closeTime: ${_this.closeTime})';
}


}

/// @nodoc
abstract mixin class $BusinessHourCopyWith<$Res>  {
  factory $BusinessHourCopyWith(BusinessHour value, $Res Function(BusinessHour) _then) = _$BusinessHourCopyWithImpl;
@useResult
$Res call({
 int dayOfWeek, String openTime, String closeTime
});




}
/// @nodoc
class _$BusinessHourCopyWithImpl<$Res>
    implements $BusinessHourCopyWith<$Res> {
  _$BusinessHourCopyWithImpl(this._self, this._then);

  final BusinessHour _self;
  final $Res Function(BusinessHour) _then;

/// Create a copy of BusinessHour
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dayOfWeek = null,Object? openTime = null,Object? closeTime = null,}) {
  return _then(BusinessHour(
dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int,openTime: null == openTime ? _self.openTime : openTime // ignore: cast_nullable_to_non_nullable
as String,closeTime: null == closeTime ? _self.closeTime : closeTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BusinessHour].
extension BusinessHourPatterns on BusinessHour {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BusinessHour value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BusinessHour() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BusinessHour value)  $default,){
final _that = this;
switch (_that) {
case _BusinessHour():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BusinessHour value)?  $default,){
final _that = this;
switch (_that) {
case _BusinessHour() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int dayOfWeek,  String openTime,  String closeTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BusinessHour() when $default != null:
return $default(_that.dayOfWeek,_that.openTime,_that.closeTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int dayOfWeek,  String openTime,  String closeTime)  $default,) {final _that = this;
switch (_that) {
case _BusinessHour():
return $default(_that.dayOfWeek,_that.openTime,_that.closeTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int dayOfWeek,  String openTime,  String closeTime)?  $default,) {final _that = this;
switch (_that) {
case _BusinessHour() when $default != null:
return $default(_that.dayOfWeek,_that.openTime,_that.closeTime);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BusinessHour implements BusinessHour {
  const _BusinessHour({required this.dayOfWeek, required this.openTime, required this.closeTime});
  factory _BusinessHour.fromJson(Map<String, dynamic> json) => _$BusinessHourFromJson(json);

@override final  int dayOfWeek;
@override final  String openTime;
@override final  String closeTime;

/// Create a copy of BusinessHour
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BusinessHourCopyWith<_BusinessHour> get copyWith => __$BusinessHourCopyWithImpl<_BusinessHour>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BusinessHourToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BusinessHour&&(identical(other.dayOfWeek, dayOfWeek) || other.dayOfWeek == dayOfWeek)&&(identical(other.openTime, openTime) || other.openTime == openTime)&&(identical(other.closeTime, closeTime) || other.closeTime == closeTime));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dayOfWeek,openTime,closeTime);
}

@override
String toString() {
    return 'BusinessHour(dayOfWeek: $dayOfWeek, openTime: $openTime, closeTime: $closeTime)';
}


}

/// @nodoc
abstract mixin class _$BusinessHourCopyWith<$Res> implements $BusinessHourCopyWith<$Res> {
  factory _$BusinessHourCopyWith(_BusinessHour value, $Res Function(_BusinessHour) _then) = __$BusinessHourCopyWithImpl;
@override @useResult
$Res call({
 int dayOfWeek, String openTime, String closeTime
});




}
/// @nodoc
class __$BusinessHourCopyWithImpl<$Res>
    implements _$BusinessHourCopyWith<$Res> {
  __$BusinessHourCopyWithImpl(this._self, this._then);

  final _BusinessHour _self;
  final $Res Function(_BusinessHour) _then;

/// Create a copy of BusinessHour
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dayOfWeek = null,Object? openTime = null,Object? closeTime = null,}) {
  return _then(_BusinessHour(
dayOfWeek: null == dayOfWeek ? _self.dayOfWeek : dayOfWeek // ignore: cast_nullable_to_non_nullable
as int,openTime: null == openTime ? _self.openTime : openTime // ignore: cast_nullable_to_non_nullable
as String,closeTime: null == closeTime ? _self.closeTime : closeTime // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ShopDetail {

 int get id; String get name; String get description; String get address; String get phone; String get timezone; int get slotMinutes; List<BusinessHour> get businessHours;
/// Create a copy of ShopDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopDetailCopyWith<ShopDetail> get copyWith => _$ShopDetailCopyWithImpl<ShopDetail>(this as ShopDetail, _$identity);

  /// Serializes this ShopDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ShopDetail;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopDetail&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.slotMinutes, _this.slotMinutes) || other.slotMinutes == _this.slotMinutes)&&const DeepCollectionEquality().equals(other.businessHours, _this.businessHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ShopDetail;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.address,_this.phone,_this.timezone,_this.slotMinutes,const DeepCollectionEquality().hash(_this.businessHours));
}

@override
String toString() {
  final _this = this as ShopDetail;
  return 'ShopDetail(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, address: ${_this.address}, phone: ${_this.phone}, timezone: ${_this.timezone}, slotMinutes: ${_this.slotMinutes}, businessHours: ${_this.businessHours})';
}


}

/// @nodoc
abstract mixin class $ShopDetailCopyWith<$Res>  {
  factory $ShopDetailCopyWith(ShopDetail value, $Res Function(ShopDetail) _then) = _$ShopDetailCopyWithImpl;
@useResult
$Res call({
 int id, String name, String description, String address, String phone, String timezone, int slotMinutes, List<BusinessHour> businessHours
});




}
/// @nodoc
class _$ShopDetailCopyWithImpl<$Res>
    implements $ShopDetailCopyWith<$Res> {
  _$ShopDetailCopyWithImpl(this._self, this._then);

  final ShopDetail _self;
  final $Res Function(ShopDetail) _then;

/// Create a copy of ShopDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? address = null,Object? phone = null,Object? timezone = null,Object? slotMinutes = null,Object? businessHours = null,}) {
  return _then(ShopDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,slotMinutes: null == slotMinutes ? _self.slotMinutes : slotMinutes // ignore: cast_nullable_to_non_nullable
as int,businessHours: null == businessHours ? _self.businessHours : businessHours // ignore: cast_nullable_to_non_nullable
as List<BusinessHour>,
  ));
}

}


/// Adds pattern-matching-related methods to [ShopDetail].
extension ShopDetailPatterns on ShopDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ShopDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ShopDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ShopDetail value)  $default,){
final _that = this;
switch (_that) {
case _ShopDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ShopDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ShopDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String description,  String address,  String phone,  String timezone,  int slotMinutes,  List<BusinessHour> businessHours)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ShopDetail() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.address,_that.phone,_that.timezone,_that.slotMinutes,_that.businessHours);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String description,  String address,  String phone,  String timezone,  int slotMinutes,  List<BusinessHour> businessHours)  $default,) {final _that = this;
switch (_that) {
case _ShopDetail():
return $default(_that.id,_that.name,_that.description,_that.address,_that.phone,_that.timezone,_that.slotMinutes,_that.businessHours);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String description,  String address,  String phone,  String timezone,  int slotMinutes,  List<BusinessHour> businessHours)?  $default,) {final _that = this;
switch (_that) {
case _ShopDetail() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.address,_that.phone,_that.timezone,_that.slotMinutes,_that.businessHours);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ShopDetail implements ShopDetail {
  const _ShopDetail({required this.id, required this.name, required this.description, required this.address, required this.phone, required this.timezone, required this.slotMinutes, required  List<BusinessHour> businessHours}): _businessHours = businessHours;
  factory _ShopDetail.fromJson(Map<String, dynamic> json) => _$ShopDetailFromJson(json);

@override final  int id;
@override final  String name;
@override final  String description;
@override final  String address;
@override final  String phone;
@override final  String timezone;
@override final  int slotMinutes;
 final  List<BusinessHour> _businessHours;
@override List<BusinessHour> get businessHours {
  if (_businessHours is EqualUnmodifiableListView) return _businessHours;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_businessHours);
}


/// Create a copy of ShopDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShopDetailCopyWith<_ShopDetail> get copyWith => __$ShopDetailCopyWithImpl<_ShopDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShopDetailToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ShopDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.address, address) || other.address == address)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.slotMinutes, slotMinutes) || other.slotMinutes == slotMinutes)&&const DeepCollectionEquality().equals(other.businessHours, _businessHours));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,address,phone,timezone,slotMinutes,const DeepCollectionEquality().hash(_businessHours));
}

@override
String toString() {
    return 'ShopDetail(id: $id, name: $name, description: $description, address: $address, phone: $phone, timezone: $timezone, slotMinutes: $slotMinutes, businessHours: $businessHours)';
}


}

/// @nodoc
abstract mixin class _$ShopDetailCopyWith<$Res> implements $ShopDetailCopyWith<$Res> {
  factory _$ShopDetailCopyWith(_ShopDetail value, $Res Function(_ShopDetail) _then) = __$ShopDetailCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String description, String address, String phone, String timezone, int slotMinutes, List<BusinessHour> businessHours
});




}
/// @nodoc
class __$ShopDetailCopyWithImpl<$Res>
    implements _$ShopDetailCopyWith<$Res> {
  __$ShopDetailCopyWithImpl(this._self, this._then);

  final _ShopDetail _self;
  final $Res Function(_ShopDetail) _then;

/// Create a copy of ShopDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? address = null,Object? phone = null,Object? timezone = null,Object? slotMinutes = null,Object? businessHours = null,}) {
  return _then(_ShopDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,slotMinutes: null == slotMinutes ? _self.slotMinutes : slotMinutes // ignore: cast_nullable_to_non_nullable
as int,businessHours: null == businessHours ? _self._businessHours : businessHours // ignore: cast_nullable_to_non_nullable
as List<BusinessHour>,
  ));
}


}


/// @nodoc
mixin _$Slot {

@ShopDateTimeConverter() ShopDateTime get startAt;@ShopDateTimeConverter() ShopDateTime get endAt; bool get available;
/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SlotCopyWith<Slot> get copyWith => _$SlotCopyWithImpl<Slot>(this as Slot, _$identity);

  /// Serializes this Slot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Slot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Slot&&(identical(other.startAt, _this.startAt) || other.startAt == _this.startAt)&&(identical(other.endAt, _this.endAt) || other.endAt == _this.endAt)&&(identical(other.available, _this.available) || other.available == _this.available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Slot;
  return Object.hash(runtimeType,_this.startAt,_this.endAt,_this.available);
}

@override
String toString() {
  final _this = this as Slot;
  return 'Slot(startAt: ${_this.startAt}, endAt: ${_this.endAt}, available: ${_this.available})';
}


}

/// @nodoc
abstract mixin class $SlotCopyWith<$Res>  {
  factory $SlotCopyWith(Slot value, $Res Function(Slot) _then) = _$SlotCopyWithImpl;
@useResult
$Res call({
@ShopDateTimeConverter() ShopDateTime startAt,@ShopDateTimeConverter() ShopDateTime endAt, bool available
});




}
/// @nodoc
class _$SlotCopyWithImpl<$Res>
    implements $SlotCopyWith<$Res> {
  _$SlotCopyWithImpl(this._self, this._then);

  final Slot _self;
  final $Res Function(Slot) _then;

/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startAt = null,Object? endAt = null,Object? available = null,}) {
  return _then(Slot(
startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as ShopDateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as ShopDateTime,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Slot].
extension SlotPatterns on Slot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Slot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Slot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Slot value)  $default,){
final _that = this;
switch (_that) {
case _Slot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Slot value)?  $default,){
final _that = this;
switch (_that) {
case _Slot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@ShopDateTimeConverter()  ShopDateTime startAt, @ShopDateTimeConverter()  ShopDateTime endAt,  bool available)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Slot() when $default != null:
return $default(_that.startAt,_that.endAt,_that.available);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@ShopDateTimeConverter()  ShopDateTime startAt, @ShopDateTimeConverter()  ShopDateTime endAt,  bool available)  $default,) {final _that = this;
switch (_that) {
case _Slot():
return $default(_that.startAt,_that.endAt,_that.available);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@ShopDateTimeConverter()  ShopDateTime startAt, @ShopDateTimeConverter()  ShopDateTime endAt,  bool available)?  $default,) {final _that = this;
switch (_that) {
case _Slot() when $default != null:
return $default(_that.startAt,_that.endAt,_that.available);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Slot implements Slot {
  const _Slot({@ShopDateTimeConverter() required this.startAt, @ShopDateTimeConverter() required this.endAt, required this.available});
  factory _Slot.fromJson(Map<String, dynamic> json) => _$SlotFromJson(json);

@override@ShopDateTimeConverter() final  ShopDateTime startAt;
@override@ShopDateTimeConverter() final  ShopDateTime endAt;
@override final  bool available;

/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SlotCopyWith<_Slot> get copyWith => __$SlotCopyWithImpl<_Slot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SlotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Slot&&(identical(other.startAt, startAt) || other.startAt == startAt)&&(identical(other.endAt, endAt) || other.endAt == endAt)&&(identical(other.available, available) || other.available == available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,startAt,endAt,available);
}

@override
String toString() {
    return 'Slot(startAt: $startAt, endAt: $endAt, available: $available)';
}


}

/// @nodoc
abstract mixin class _$SlotCopyWith<$Res> implements $SlotCopyWith<$Res> {
  factory _$SlotCopyWith(_Slot value, $Res Function(_Slot) _then) = __$SlotCopyWithImpl;
@override @useResult
$Res call({
@ShopDateTimeConverter() ShopDateTime startAt,@ShopDateTimeConverter() ShopDateTime endAt, bool available
});




}
/// @nodoc
class __$SlotCopyWithImpl<$Res>
    implements _$SlotCopyWith<$Res> {
  __$SlotCopyWithImpl(this._self, this._then);

  final _Slot _self;
  final $Res Function(_Slot) _then;

/// Create a copy of Slot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startAt = null,Object? endAt = null,Object? available = null,}) {
  return _then(_Slot(
startAt: null == startAt ? _self.startAt : startAt // ignore: cast_nullable_to_non_nullable
as ShopDateTime,endAt: null == endAt ? _self.endAt : endAt // ignore: cast_nullable_to_non_nullable
as ShopDateTime,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Availability {

 int get shopId; String get date; String get timezone; bool get closed; List<Slot> get slots;
/// Create a copy of Availability
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvailabilityCopyWith<Availability> get copyWith => _$AvailabilityCopyWithImpl<Availability>(this as Availability, _$identity);

  /// Serializes this Availability to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Availability;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Availability&&(identical(other.shopId, _this.shopId) || other.shopId == _this.shopId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.closed, _this.closed) || other.closed == _this.closed)&&const DeepCollectionEquality().equals(other.slots, _this.slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Availability;
  return Object.hash(runtimeType,_this.shopId,_this.date,_this.timezone,_this.closed,const DeepCollectionEquality().hash(_this.slots));
}

@override
String toString() {
  final _this = this as Availability;
  return 'Availability(shopId: ${_this.shopId}, date: ${_this.date}, timezone: ${_this.timezone}, closed: ${_this.closed}, slots: ${_this.slots})';
}


}

/// @nodoc
abstract mixin class $AvailabilityCopyWith<$Res>  {
  factory $AvailabilityCopyWith(Availability value, $Res Function(Availability) _then) = _$AvailabilityCopyWithImpl;
@useResult
$Res call({
 int shopId, String date, String timezone, bool closed, List<Slot> slots
});




}
/// @nodoc
class _$AvailabilityCopyWithImpl<$Res>
    implements $AvailabilityCopyWith<$Res> {
  _$AvailabilityCopyWithImpl(this._self, this._then);

  final Availability _self;
  final $Res Function(Availability) _then;

/// Create a copy of Availability
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? shopId = null,Object? date = null,Object? timezone = null,Object? closed = null,Object? slots = null,}) {
  return _then(Availability(
shopId: null == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<Slot>,
  ));
}

}


/// Adds pattern-matching-related methods to [Availability].
extension AvailabilityPatterns on Availability {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Availability value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Availability() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Availability value)  $default,){
final _that = this;
switch (_that) {
case _Availability():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Availability value)?  $default,){
final _that = this;
switch (_that) {
case _Availability() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int shopId,  String date,  String timezone,  bool closed,  List<Slot> slots)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Availability() when $default != null:
return $default(_that.shopId,_that.date,_that.timezone,_that.closed,_that.slots);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int shopId,  String date,  String timezone,  bool closed,  List<Slot> slots)  $default,) {final _that = this;
switch (_that) {
case _Availability():
return $default(_that.shopId,_that.date,_that.timezone,_that.closed,_that.slots);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int shopId,  String date,  String timezone,  bool closed,  List<Slot> slots)?  $default,) {final _that = this;
switch (_that) {
case _Availability() when $default != null:
return $default(_that.shopId,_that.date,_that.timezone,_that.closed,_that.slots);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Availability implements Availability {
  const _Availability({required this.shopId, required this.date, required this.timezone, required this.closed, required  List<Slot> slots}): _slots = slots;
  factory _Availability.fromJson(Map<String, dynamic> json) => _$AvailabilityFromJson(json);

@override final  int shopId;
@override final  String date;
@override final  String timezone;
@override final  bool closed;
 final  List<Slot> _slots;
@override List<Slot> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}


/// Create a copy of Availability
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvailabilityCopyWith<_Availability> get copyWith => __$AvailabilityCopyWithImpl<_Availability>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AvailabilityToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Availability&&(identical(other.shopId, shopId) || other.shopId == shopId)&&(identical(other.date, date) || other.date == date)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.closed, closed) || other.closed == closed)&&const DeepCollectionEquality().equals(other.slots, _slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,shopId,date,timezone,closed,const DeepCollectionEquality().hash(_slots));
}

@override
String toString() {
    return 'Availability(shopId: $shopId, date: $date, timezone: $timezone, closed: $closed, slots: $slots)';
}


}

/// @nodoc
abstract mixin class _$AvailabilityCopyWith<$Res> implements $AvailabilityCopyWith<$Res> {
  factory _$AvailabilityCopyWith(_Availability value, $Res Function(_Availability) _then) = __$AvailabilityCopyWithImpl;
@override @useResult
$Res call({
 int shopId, String date, String timezone, bool closed, List<Slot> slots
});




}
/// @nodoc
class __$AvailabilityCopyWithImpl<$Res>
    implements _$AvailabilityCopyWith<$Res> {
  __$AvailabilityCopyWithImpl(this._self, this._then);

  final _Availability _self;
  final $Res Function(_Availability) _then;

/// Create a copy of Availability
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? shopId = null,Object? date = null,Object? timezone = null,Object? closed = null,Object? slots = null,}) {
  return _then(_Availability(
shopId: null == shopId ? _self.shopId : shopId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as bool,slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<Slot>,
  ));
}


}

// dart format on
