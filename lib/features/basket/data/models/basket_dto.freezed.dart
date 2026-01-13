// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BasketDto {

 int get id;@JsonKey(name: 'announcement') BasketAnnouncementDto get announcement;@JsonKey(name: 'created_at') String get createdAt;@JsonKey(name: 'user_id') int get userId;
/// Create a copy of BasketDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasketDtoCopyWith<BasketDto> get copyWith => _$BasketDtoCopyWithImpl<BasketDto>(this as BasketDto, _$identity);

  /// Serializes this BasketDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasketDto&&(identical(other.id, id) || other.id == id)&&(identical(other.announcement, announcement) || other.announcement == announcement)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,announcement,createdAt,userId);

@override
String toString() {
  return 'BasketDto(id: $id, announcement: $announcement, createdAt: $createdAt, userId: $userId)';
}


}

/// @nodoc
abstract mixin class $BasketDtoCopyWith<$Res>  {
  factory $BasketDtoCopyWith(BasketDto value, $Res Function(BasketDto) _then) = _$BasketDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'announcement') BasketAnnouncementDto announcement,@JsonKey(name: 'created_at') String createdAt,@JsonKey(name: 'user_id') int userId
});


$BasketAnnouncementDtoCopyWith<$Res> get announcement;

}
/// @nodoc
class _$BasketDtoCopyWithImpl<$Res>
    implements $BasketDtoCopyWith<$Res> {
  _$BasketDtoCopyWithImpl(this._self, this._then);

  final BasketDto _self;
  final $Res Function(BasketDto) _then;

/// Create a copy of BasketDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? announcement = null,Object? createdAt = null,Object? userId = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,announcement: null == announcement ? _self.announcement : announcement // ignore: cast_nullable_to_non_nullable
as BasketAnnouncementDto,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of BasketDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasketAnnouncementDtoCopyWith<$Res> get announcement {
  
  return $BasketAnnouncementDtoCopyWith<$Res>(_self.announcement, (value) {
    return _then(_self.copyWith(announcement: value));
  });
}
}


/// Adds pattern-matching-related methods to [BasketDto].
extension BasketDtoPatterns on BasketDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasketDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasketDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasketDto value)  $default,){
final _that = this;
switch (_that) {
case _BasketDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasketDto value)?  $default,){
final _that = this;
switch (_that) {
case _BasketDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'announcement')  BasketAnnouncementDto announcement, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'user_id')  int userId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasketDto() when $default != null:
return $default(_that.id,_that.announcement,_that.createdAt,_that.userId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'announcement')  BasketAnnouncementDto announcement, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'user_id')  int userId)  $default,) {final _that = this;
switch (_that) {
case _BasketDto():
return $default(_that.id,_that.announcement,_that.createdAt,_that.userId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'announcement')  BasketAnnouncementDto announcement, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'user_id')  int userId)?  $default,) {final _that = this;
switch (_that) {
case _BasketDto() when $default != null:
return $default(_that.id,_that.announcement,_that.createdAt,_that.userId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BasketDto extends BasketDto {
  const _BasketDto({required this.id, @JsonKey(name: 'announcement') required this.announcement, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'user_id') required this.userId}): super._();
  factory _BasketDto.fromJson(Map<String, dynamic> json) => _$BasketDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'announcement') final  BasketAnnouncementDto announcement;
@override@JsonKey(name: 'created_at') final  String createdAt;
@override@JsonKey(name: 'user_id') final  int userId;

/// Create a copy of BasketDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasketDtoCopyWith<_BasketDto> get copyWith => __$BasketDtoCopyWithImpl<_BasketDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BasketDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasketDto&&(identical(other.id, id) || other.id == id)&&(identical(other.announcement, announcement) || other.announcement == announcement)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.userId, userId) || other.userId == userId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,announcement,createdAt,userId);

@override
String toString() {
  return 'BasketDto(id: $id, announcement: $announcement, createdAt: $createdAt, userId: $userId)';
}


}

/// @nodoc
abstract mixin class _$BasketDtoCopyWith<$Res> implements $BasketDtoCopyWith<$Res> {
  factory _$BasketDtoCopyWith(_BasketDto value, $Res Function(_BasketDto) _then) = __$BasketDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'announcement') BasketAnnouncementDto announcement,@JsonKey(name: 'created_at') String createdAt,@JsonKey(name: 'user_id') int userId
});


@override $BasketAnnouncementDtoCopyWith<$Res> get announcement;

}
/// @nodoc
class __$BasketDtoCopyWithImpl<$Res>
    implements _$BasketDtoCopyWith<$Res> {
  __$BasketDtoCopyWithImpl(this._self, this._then);

  final _BasketDto _self;
  final $Res Function(_BasketDto) _then;

/// Create a copy of BasketDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? announcement = null,Object? createdAt = null,Object? userId = null,}) {
  return _then(_BasketDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,announcement: null == announcement ? _self.announcement : announcement // ignore: cast_nullable_to_non_nullable
as BasketAnnouncementDto,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of BasketDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasketAnnouncementDtoCopyWith<$Res> get announcement {
  
  return $BasketAnnouncementDtoCopyWith<$Res>(_self.announcement, (value) {
    return _then(_self.copyWith(announcement: value));
  });
}
}


/// @nodoc
mixin _$BasketAnnouncementDto {

 int get id; String get title; String get description; String get price;@JsonKey(name: 'category') int get category;@JsonKey(name: 'category_name') String get categoryName; String get location;@JsonKey(name: 'created_at') String get createdAt; String get status; List<String> get images;@JsonKey(name: 'user') BasketUserDto get user;
/// Create a copy of BasketAnnouncementDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasketAnnouncementDtoCopyWith<BasketAnnouncementDto> get copyWith => _$BasketAnnouncementDtoCopyWithImpl<BasketAnnouncementDto>(this as BasketAnnouncementDto, _$identity);

  /// Serializes this BasketAnnouncementDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasketAnnouncementDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.location, location) || other.location == location)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,price,category,categoryName,location,createdAt,status,const DeepCollectionEquality().hash(images),user);

@override
String toString() {
  return 'BasketAnnouncementDto(id: $id, title: $title, description: $description, price: $price, category: $category, categoryName: $categoryName, location: $location, createdAt: $createdAt, status: $status, images: $images, user: $user)';
}


}

/// @nodoc
abstract mixin class $BasketAnnouncementDtoCopyWith<$Res>  {
  factory $BasketAnnouncementDtoCopyWith(BasketAnnouncementDto value, $Res Function(BasketAnnouncementDto) _then) = _$BasketAnnouncementDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String description, String price,@JsonKey(name: 'category') int category,@JsonKey(name: 'category_name') String categoryName, String location,@JsonKey(name: 'created_at') String createdAt, String status, List<String> images,@JsonKey(name: 'user') BasketUserDto user
});


$BasketUserDtoCopyWith<$Res> get user;

}
/// @nodoc
class _$BasketAnnouncementDtoCopyWithImpl<$Res>
    implements $BasketAnnouncementDtoCopyWith<$Res> {
  _$BasketAnnouncementDtoCopyWithImpl(this._self, this._then);

  final BasketAnnouncementDto _self;
  final $Res Function(BasketAnnouncementDto) _then;

/// Create a copy of BasketAnnouncementDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? price = null,Object? category = null,Object? categoryName = null,Object? location = null,Object? createdAt = null,Object? status = null,Object? images = null,Object? user = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as BasketUserDto,
  ));
}
/// Create a copy of BasketAnnouncementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasketUserDtoCopyWith<$Res> get user {
  
  return $BasketUserDtoCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [BasketAnnouncementDto].
extension BasketAnnouncementDtoPatterns on BasketAnnouncementDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasketAnnouncementDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasketAnnouncementDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasketAnnouncementDto value)  $default,){
final _that = this;
switch (_that) {
case _BasketAnnouncementDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasketAnnouncementDto value)?  $default,){
final _that = this;
switch (_that) {
case _BasketAnnouncementDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String price, @JsonKey(name: 'category')  int category, @JsonKey(name: 'category_name')  String categoryName,  String location, @JsonKey(name: 'created_at')  String createdAt,  String status,  List<String> images, @JsonKey(name: 'user')  BasketUserDto user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasketAnnouncementDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.price,_that.category,_that.categoryName,_that.location,_that.createdAt,_that.status,_that.images,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String price, @JsonKey(name: 'category')  int category, @JsonKey(name: 'category_name')  String categoryName,  String location, @JsonKey(name: 'created_at')  String createdAt,  String status,  List<String> images, @JsonKey(name: 'user')  BasketUserDto user)  $default,) {final _that = this;
switch (_that) {
case _BasketAnnouncementDto():
return $default(_that.id,_that.title,_that.description,_that.price,_that.category,_that.categoryName,_that.location,_that.createdAt,_that.status,_that.images,_that.user);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String description,  String price, @JsonKey(name: 'category')  int category, @JsonKey(name: 'category_name')  String categoryName,  String location, @JsonKey(name: 'created_at')  String createdAt,  String status,  List<String> images, @JsonKey(name: 'user')  BasketUserDto user)?  $default,) {final _that = this;
switch (_that) {
case _BasketAnnouncementDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.price,_that.category,_that.categoryName,_that.location,_that.createdAt,_that.status,_that.images,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BasketAnnouncementDto implements BasketAnnouncementDto {
  const _BasketAnnouncementDto({required this.id, required this.title, required this.description, required this.price, @JsonKey(name: 'category') required this.category, @JsonKey(name: 'category_name') required this.categoryName, required this.location, @JsonKey(name: 'created_at') required this.createdAt, required this.status, required final  List<String> images, @JsonKey(name: 'user') required this.user}): _images = images;
  factory _BasketAnnouncementDto.fromJson(Map<String, dynamic> json) => _$BasketAnnouncementDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  String description;
@override final  String price;
@override@JsonKey(name: 'category') final  int category;
@override@JsonKey(name: 'category_name') final  String categoryName;
@override final  String location;
@override@JsonKey(name: 'created_at') final  String createdAt;
@override final  String status;
 final  List<String> _images;
@override List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

@override@JsonKey(name: 'user') final  BasketUserDto user;

/// Create a copy of BasketAnnouncementDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasketAnnouncementDtoCopyWith<_BasketAnnouncementDto> get copyWith => __$BasketAnnouncementDtoCopyWithImpl<_BasketAnnouncementDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BasketAnnouncementDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasketAnnouncementDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.location, location) || other.location == location)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,price,category,categoryName,location,createdAt,status,const DeepCollectionEquality().hash(_images),user);

@override
String toString() {
  return 'BasketAnnouncementDto(id: $id, title: $title, description: $description, price: $price, category: $category, categoryName: $categoryName, location: $location, createdAt: $createdAt, status: $status, images: $images, user: $user)';
}


}

/// @nodoc
abstract mixin class _$BasketAnnouncementDtoCopyWith<$Res> implements $BasketAnnouncementDtoCopyWith<$Res> {
  factory _$BasketAnnouncementDtoCopyWith(_BasketAnnouncementDto value, $Res Function(_BasketAnnouncementDto) _then) = __$BasketAnnouncementDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String description, String price,@JsonKey(name: 'category') int category,@JsonKey(name: 'category_name') String categoryName, String location,@JsonKey(name: 'created_at') String createdAt, String status, List<String> images,@JsonKey(name: 'user') BasketUserDto user
});


@override $BasketUserDtoCopyWith<$Res> get user;

}
/// @nodoc
class __$BasketAnnouncementDtoCopyWithImpl<$Res>
    implements _$BasketAnnouncementDtoCopyWith<$Res> {
  __$BasketAnnouncementDtoCopyWithImpl(this._self, this._then);

  final _BasketAnnouncementDto _self;
  final $Res Function(_BasketAnnouncementDto) _then;

/// Create a copy of BasketAnnouncementDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? price = null,Object? category = null,Object? categoryName = null,Object? location = null,Object? createdAt = null,Object? status = null,Object? images = null,Object? user = null,}) {
  return _then(_BasketAnnouncementDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as BasketUserDto,
  ));
}

/// Create a copy of BasketAnnouncementDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BasketUserDtoCopyWith<$Res> get user {
  
  return $BasketUserDtoCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$BasketUserDto {

 int get id; String? get phone; String? get avatar;@JsonKey(name: 'tg_username') String? get tgUsername;
/// Create a copy of BasketUserDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasketUserDtoCopyWith<BasketUserDto> get copyWith => _$BasketUserDtoCopyWithImpl<BasketUserDto>(this as BasketUserDto, _$identity);

  /// Serializes this BasketUserDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BasketUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.tgUsername, tgUsername) || other.tgUsername == tgUsername));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,phone,avatar,tgUsername);

@override
String toString() {
  return 'BasketUserDto(id: $id, phone: $phone, avatar: $avatar, tgUsername: $tgUsername)';
}


}

/// @nodoc
abstract mixin class $BasketUserDtoCopyWith<$Res>  {
  factory $BasketUserDtoCopyWith(BasketUserDto value, $Res Function(BasketUserDto) _then) = _$BasketUserDtoCopyWithImpl;
@useResult
$Res call({
 int id, String? phone, String? avatar,@JsonKey(name: 'tg_username') String? tgUsername
});




}
/// @nodoc
class _$BasketUserDtoCopyWithImpl<$Res>
    implements $BasketUserDtoCopyWith<$Res> {
  _$BasketUserDtoCopyWithImpl(this._self, this._then);

  final BasketUserDto _self;
  final $Res Function(BasketUserDto) _then;

/// Create a copy of BasketUserDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? phone = freezed,Object? avatar = freezed,Object? tgUsername = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,tgUsername: freezed == tgUsername ? _self.tgUsername : tgUsername // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BasketUserDto].
extension BasketUserDtoPatterns on BasketUserDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BasketUserDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BasketUserDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BasketUserDto value)  $default,){
final _that = this;
switch (_that) {
case _BasketUserDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BasketUserDto value)?  $default,){
final _that = this;
switch (_that) {
case _BasketUserDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? phone,  String? avatar, @JsonKey(name: 'tg_username')  String? tgUsername)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BasketUserDto() when $default != null:
return $default(_that.id,_that.phone,_that.avatar,_that.tgUsername);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? phone,  String? avatar, @JsonKey(name: 'tg_username')  String? tgUsername)  $default,) {final _that = this;
switch (_that) {
case _BasketUserDto():
return $default(_that.id,_that.phone,_that.avatar,_that.tgUsername);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? phone,  String? avatar, @JsonKey(name: 'tg_username')  String? tgUsername)?  $default,) {final _that = this;
switch (_that) {
case _BasketUserDto() when $default != null:
return $default(_that.id,_that.phone,_that.avatar,_that.tgUsername);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BasketUserDto implements BasketUserDto {
  const _BasketUserDto({required this.id, this.phone, this.avatar, @JsonKey(name: 'tg_username') this.tgUsername});
  factory _BasketUserDto.fromJson(Map<String, dynamic> json) => _$BasketUserDtoFromJson(json);

@override final  int id;
@override final  String? phone;
@override final  String? avatar;
@override@JsonKey(name: 'tg_username') final  String? tgUsername;

/// Create a copy of BasketUserDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BasketUserDtoCopyWith<_BasketUserDto> get copyWith => __$BasketUserDtoCopyWithImpl<_BasketUserDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BasketUserDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BasketUserDto&&(identical(other.id, id) || other.id == id)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.tgUsername, tgUsername) || other.tgUsername == tgUsername));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,phone,avatar,tgUsername);

@override
String toString() {
  return 'BasketUserDto(id: $id, phone: $phone, avatar: $avatar, tgUsername: $tgUsername)';
}


}

/// @nodoc
abstract mixin class _$BasketUserDtoCopyWith<$Res> implements $BasketUserDtoCopyWith<$Res> {
  factory _$BasketUserDtoCopyWith(_BasketUserDto value, $Res Function(_BasketUserDto) _then) = __$BasketUserDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String? phone, String? avatar,@JsonKey(name: 'tg_username') String? tgUsername
});




}
/// @nodoc
class __$BasketUserDtoCopyWithImpl<$Res>
    implements _$BasketUserDtoCopyWith<$Res> {
  __$BasketUserDtoCopyWithImpl(this._self, this._then);

  final _BasketUserDto _self;
  final $Res Function(_BasketUserDto) _then;

/// Create a copy of BasketUserDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? phone = freezed,Object? avatar = freezed,Object? tgUsername = freezed,}) {
  return _then(_BasketUserDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,tgUsername: freezed == tgUsername ? _self.tgUsername : tgUsername // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
