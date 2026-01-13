// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BasketEntity {

 int get id;// Announcement ID (used for navigation/removal)
 int get basketId;// The ID of the basket entry
 String get title; String get description; String get price; String get imageUrl; String get location; String get createdAt; String? get userPhone;
/// Create a copy of BasketEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasketEntityCopyWith<BasketEntity> get copyWith => _$BasketEntityCopyWithImpl<BasketEntity>(this as BasketEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasketEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.basketId, basketId) || other.basketId == basketId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.location, location) || other.location == location)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userPhone, userPhone) || other.userPhone == userPhone));
}


@override
int get hashCode => Object.hash(runtimeType,id,basketId,title,description,price,imageUrl,location,createdAt,userPhone);

@override
String toString() {
  return 'BasketEntity(id: $id, basketId: $basketId, title: $title, description: $description, price: $price, imageUrl: $imageUrl, location: $location, createdAt: $createdAt, userPhone: $userPhone)';
}


}

/// @nodoc
abstract mixin class $BasketEntityCopyWith<$Res>  {
  factory $BasketEntityCopyWith(BasketEntity value, $Res Function(BasketEntity) _then) = _$BasketEntityCopyWithImpl;
@useResult
$Res call({
 int id, int basketId, String title, String description, String price, String imageUrl, String location, String createdAt, String? userPhone
});




}
/// @nodoc
class _$BasketEntityCopyWithImpl<$Res>
    implements $BasketEntityCopyWith<$Res> {
  _$BasketEntityCopyWithImpl(this._self, this._then);

  final BasketEntity _self;
  final $Res Function(BasketEntity) _then;

/// Create a copy of BasketEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? basketId = null,Object? title = null,Object? description = null,Object? price = null,Object? imageUrl = null,Object? location = null,Object? createdAt = null,Object? userPhone = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,basketId: null == basketId ? _self.basketId : basketId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,userPhone: freezed == userPhone ? _self.userPhone : userPhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BasketEntity].
extension BasketEntityPatterns on BasketEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasketEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasketEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasketEntity value)  $default,){
final _that = this;
switch (_that) {
case _BasketEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasketEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BasketEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int basketId,  String title,  String description,  String price,  String imageUrl,  String location,  String createdAt,  String? userPhone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasketEntity() when $default != null:
return $default(_that.id,_that.basketId,_that.title,_that.description,_that.price,_that.imageUrl,_that.location,_that.createdAt,_that.userPhone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int basketId,  String title,  String description,  String price,  String imageUrl,  String location,  String createdAt,  String? userPhone)  $default,) {final _that = this;
switch (_that) {
case _BasketEntity():
return $default(_that.id,_that.basketId,_that.title,_that.description,_that.price,_that.imageUrl,_that.location,_that.createdAt,_that.userPhone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int basketId,  String title,  String description,  String price,  String imageUrl,  String location,  String createdAt,  String? userPhone)?  $default,) {final _that = this;
switch (_that) {
case _BasketEntity() when $default != null:
return $default(_that.id,_that.basketId,_that.title,_that.description,_that.price,_that.imageUrl,_that.location,_that.createdAt,_that.userPhone);case _:
  return null;

}
}

}

/// @nodoc


class _BasketEntity implements BasketEntity {
  const _BasketEntity({required this.id, required this.basketId, required this.title, required this.description, required this.price, required this.imageUrl, required this.location, required this.createdAt, this.userPhone});
  

@override final  int id;
// Announcement ID (used for navigation/removal)
@override final  int basketId;
// The ID of the basket entry
@override final  String title;
@override final  String description;
@override final  String price;
@override final  String imageUrl;
@override final  String location;
@override final  String createdAt;
@override final  String? userPhone;

/// Create a copy of BasketEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasketEntityCopyWith<_BasketEntity> get copyWith => __$BasketEntityCopyWithImpl<_BasketEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasketEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.basketId, basketId) || other.basketId == basketId)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.location, location) || other.location == location)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userPhone, userPhone) || other.userPhone == userPhone));
}


@override
int get hashCode => Object.hash(runtimeType,id,basketId,title,description,price,imageUrl,location,createdAt,userPhone);

@override
String toString() {
  return 'BasketEntity(id: $id, basketId: $basketId, title: $title, description: $description, price: $price, imageUrl: $imageUrl, location: $location, createdAt: $createdAt, userPhone: $userPhone)';
}


}

/// @nodoc
abstract mixin class _$BasketEntityCopyWith<$Res> implements $BasketEntityCopyWith<$Res> {
  factory _$BasketEntityCopyWith(_BasketEntity value, $Res Function(_BasketEntity) _then) = __$BasketEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, int basketId, String title, String description, String price, String imageUrl, String location, String createdAt, String? userPhone
});




}
/// @nodoc
class __$BasketEntityCopyWithImpl<$Res>
    implements _$BasketEntityCopyWith<$Res> {
  __$BasketEntityCopyWithImpl(this._self, this._then);

  final _BasketEntity _self;
  final $Res Function(_BasketEntity) _then;

/// Create a copy of BasketEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? basketId = null,Object? title = null,Object? description = null,Object? price = null,Object? imageUrl = null,Object? location = null,Object? createdAt = null,Object? userPhone = freezed,}) {
  return _then(_BasketEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,basketId: null == basketId ? _self.basketId : basketId // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,imageUrl: null == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,userPhone: freezed == userPhone ? _self.userPhone : userPhone // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
