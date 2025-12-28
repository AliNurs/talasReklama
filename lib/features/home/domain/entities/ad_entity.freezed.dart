// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ad_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdEntity {

// required String id,
// required String title,
// required String description,
// required int price,
// required String imageUrl,
// required String authorName,
// required String authorAvatarUrl,
// required String phone,
// required bool isFavorite,
 int get id; String get title; String get description; String get price; int get category; String? get categoryName; String? get location; String? get status; DateTime? get createdAt; int? get imageCount; bool? get isFavorite; List<dynamic?> get images;
/// Create a copy of AdEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdEntityCopyWith<AdEntity> get copyWith => _$AdEntityCopyWithImpl<AdEntity>(this as AdEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.location, location) || other.location == location)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.imageCount, imageCount) || other.imageCount == imageCount)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&const DeepCollectionEquality().equals(other.images, images));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,price,category,categoryName,location,status,createdAt,imageCount,isFavorite,const DeepCollectionEquality().hash(images));

@override
String toString() {
  return 'AdEntity(id: $id, title: $title, description: $description, price: $price, category: $category, categoryName: $categoryName, location: $location, status: $status, createdAt: $createdAt, imageCount: $imageCount, isFavorite: $isFavorite, images: $images)';
}


}

/// @nodoc
abstract mixin class $AdEntityCopyWith<$Res>  {
  factory $AdEntityCopyWith(AdEntity value, $Res Function(AdEntity) _then) = _$AdEntityCopyWithImpl;
@useResult
$Res call({
 int id, String title, String description, String price, int category, String? categoryName, String? location, String? status, DateTime? createdAt, int? imageCount, bool? isFavorite, List<dynamic?> images
});




}
/// @nodoc
class _$AdEntityCopyWithImpl<$Res>
    implements $AdEntityCopyWith<$Res> {
  _$AdEntityCopyWithImpl(this._self, this._then);

  final AdEntity _self;
  final $Res Function(AdEntity) _then;

/// Create a copy of AdEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? price = null,Object? category = null,Object? categoryName = freezed,Object? location = freezed,Object? status = freezed,Object? createdAt = freezed,Object? imageCount = freezed,Object? isFavorite = freezed,Object? images = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,imageCount: freezed == imageCount ? _self.imageCount : imageCount // ignore: cast_nullable_to_non_nullable
as int?,isFavorite: freezed == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool?,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<dynamic?>,
  ));
}

}


/// Adds pattern-matching-related methods to [AdEntity].
extension AdEntityPatterns on AdEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdEntity value)  $default,){
final _that = this;
switch (_that) {
case _AdEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AdEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String price,  int category,  String? categoryName,  String? location,  String? status,  DateTime? createdAt,  int? imageCount,  bool? isFavorite,  List<dynamic?> images)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdEntity() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.price,_that.category,_that.categoryName,_that.location,_that.status,_that.createdAt,_that.imageCount,_that.isFavorite,_that.images);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String price,  int category,  String? categoryName,  String? location,  String? status,  DateTime? createdAt,  int? imageCount,  bool? isFavorite,  List<dynamic?> images)  $default,) {final _that = this;
switch (_that) {
case _AdEntity():
return $default(_that.id,_that.title,_that.description,_that.price,_that.category,_that.categoryName,_that.location,_that.status,_that.createdAt,_that.imageCount,_that.isFavorite,_that.images);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String description,  String price,  int category,  String? categoryName,  String? location,  String? status,  DateTime? createdAt,  int? imageCount,  bool? isFavorite,  List<dynamic?> images)?  $default,) {final _that = this;
switch (_that) {
case _AdEntity() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.price,_that.category,_that.categoryName,_that.location,_that.status,_that.createdAt,_that.imageCount,_that.isFavorite,_that.images);case _:
  return null;

}
}

}

/// @nodoc


class _AdEntity implements AdEntity {
  const _AdEntity({required this.id, required this.title, required this.description, required this.price, required this.category, required this.categoryName, required this.location, required this.status, required this.createdAt, required this.imageCount, required this.isFavorite, required final  List<dynamic?> images}): _images = images;
  

// required String id,
// required String title,
// required String description,
// required int price,
// required String imageUrl,
// required String authorName,
// required String authorAvatarUrl,
// required String phone,
// required bool isFavorite,
@override final  int id;
@override final  String title;
@override final  String description;
@override final  String price;
@override final  int category;
@override final  String? categoryName;
@override final  String? location;
@override final  String? status;
@override final  DateTime? createdAt;
@override final  int? imageCount;
@override final  bool? isFavorite;
 final  List<dynamic?> _images;
@override List<dynamic?> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}


/// Create a copy of AdEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdEntityCopyWith<_AdEntity> get copyWith => __$AdEntityCopyWithImpl<_AdEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.location, location) || other.location == location)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.imageCount, imageCount) || other.imageCount == imageCount)&&(identical(other.isFavorite, isFavorite) || other.isFavorite == isFavorite)&&const DeepCollectionEquality().equals(other._images, _images));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,price,category,categoryName,location,status,createdAt,imageCount,isFavorite,const DeepCollectionEquality().hash(_images));

@override
String toString() {
  return 'AdEntity(id: $id, title: $title, description: $description, price: $price, category: $category, categoryName: $categoryName, location: $location, status: $status, createdAt: $createdAt, imageCount: $imageCount, isFavorite: $isFavorite, images: $images)';
}


}

/// @nodoc
abstract mixin class _$AdEntityCopyWith<$Res> implements $AdEntityCopyWith<$Res> {
  factory _$AdEntityCopyWith(_AdEntity value, $Res Function(_AdEntity) _then) = __$AdEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String description, String price, int category, String? categoryName, String? location, String? status, DateTime? createdAt, int? imageCount, bool? isFavorite, List<dynamic?> images
});




}
/// @nodoc
class __$AdEntityCopyWithImpl<$Res>
    implements _$AdEntityCopyWith<$Res> {
  __$AdEntityCopyWithImpl(this._self, this._then);

  final _AdEntity _self;
  final $Res Function(_AdEntity) _then;

/// Create a copy of AdEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? price = null,Object? category = null,Object? categoryName = freezed,Object? location = freezed,Object? status = freezed,Object? createdAt = freezed,Object? imageCount = freezed,Object? isFavorite = freezed,Object? images = null,}) {
  return _then(_AdEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,imageCount: freezed == imageCount ? _self.imageCount : imageCount // ignore: cast_nullable_to_non_nullable
as int?,isFavorite: freezed == isFavorite ? _self.isFavorite : isFavorite // ignore: cast_nullable_to_non_nullable
as bool?,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<dynamic?>,
  ));
}


}

// dart format on
