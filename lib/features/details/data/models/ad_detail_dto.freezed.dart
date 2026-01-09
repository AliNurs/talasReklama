// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ad_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdDetailDto {

 int get id; String get title; String get description; String get price;@JsonKey(name: 'category') int get categoryId;@JsonKey(name: 'category_name') String? get categoryName; String? get location;@JsonKey(name: 'created_at') String? get createdAt; String? get status; List<DetailImageDto>? get images; ContactDto? get contacts;
/// Create a copy of AdDetailDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdDetailDtoCopyWith<AdDetailDto> get copyWith => _$AdDetailDtoCopyWithImpl<AdDetailDto>(this as AdDetailDto, _$identity);

  /// Serializes this AdDetailDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdDetailDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.location, location) || other.location == location)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.contacts, contacts) || other.contacts == contacts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,price,categoryId,categoryName,location,createdAt,status,const DeepCollectionEquality().hash(images),contacts);

@override
String toString() {
  return 'AdDetailDto(id: $id, title: $title, description: $description, price: $price, categoryId: $categoryId, categoryName: $categoryName, location: $location, createdAt: $createdAt, status: $status, images: $images, contacts: $contacts)';
}


}

/// @nodoc
abstract mixin class $AdDetailDtoCopyWith<$Res>  {
  factory $AdDetailDtoCopyWith(AdDetailDto value, $Res Function(AdDetailDto) _then) = _$AdDetailDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String description, String price,@JsonKey(name: 'category') int categoryId,@JsonKey(name: 'category_name') String? categoryName, String? location,@JsonKey(name: 'created_at') String? createdAt, String? status, List<DetailImageDto>? images, ContactDto? contacts
});


$ContactDtoCopyWith<$Res>? get contacts;

}
/// @nodoc
class _$AdDetailDtoCopyWithImpl<$Res>
    implements $AdDetailDtoCopyWith<$Res> {
  _$AdDetailDtoCopyWithImpl(this._self, this._then);

  final AdDetailDto _self;
  final $Res Function(AdDetailDto) _then;

/// Create a copy of AdDetailDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? price = null,Object? categoryId = null,Object? categoryName = freezed,Object? location = freezed,Object? createdAt = freezed,Object? status = freezed,Object? images = freezed,Object? contacts = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,images: freezed == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<DetailImageDto>?,contacts: freezed == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as ContactDto?,
  ));
}
/// Create a copy of AdDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactDtoCopyWith<$Res>? get contacts {
    if (_self.contacts == null) {
    return null;
  }

  return $ContactDtoCopyWith<$Res>(_self.contacts!, (value) {
    return _then(_self.copyWith(contacts: value));
  });
}
}


/// Adds pattern-matching-related methods to [AdDetailDto].
extension AdDetailDtoPatterns on AdDetailDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdDetailDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdDetailDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdDetailDto value)  $default,){
final _that = this;
switch (_that) {
case _AdDetailDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdDetailDto value)?  $default,){
final _that = this;
switch (_that) {
case _AdDetailDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String price, @JsonKey(name: 'category')  int categoryId, @JsonKey(name: 'category_name')  String? categoryName,  String? location, @JsonKey(name: 'created_at')  String? createdAt,  String? status,  List<DetailImageDto>? images,  ContactDto? contacts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdDetailDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.price,_that.categoryId,_that.categoryName,_that.location,_that.createdAt,_that.status,_that.images,_that.contacts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String price, @JsonKey(name: 'category')  int categoryId, @JsonKey(name: 'category_name')  String? categoryName,  String? location, @JsonKey(name: 'created_at')  String? createdAt,  String? status,  List<DetailImageDto>? images,  ContactDto? contacts)  $default,) {final _that = this;
switch (_that) {
case _AdDetailDto():
return $default(_that.id,_that.title,_that.description,_that.price,_that.categoryId,_that.categoryName,_that.location,_that.createdAt,_that.status,_that.images,_that.contacts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String description,  String price, @JsonKey(name: 'category')  int categoryId, @JsonKey(name: 'category_name')  String? categoryName,  String? location, @JsonKey(name: 'created_at')  String? createdAt,  String? status,  List<DetailImageDto>? images,  ContactDto? contacts)?  $default,) {final _that = this;
switch (_that) {
case _AdDetailDto() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.price,_that.categoryId,_that.categoryName,_that.location,_that.createdAt,_that.status,_that.images,_that.contacts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdDetailDto extends AdDetailDto {
  const _AdDetailDto({required this.id, required this.title, required this.description, required this.price, @JsonKey(name: 'category') required this.categoryId, @JsonKey(name: 'category_name') this.categoryName, this.location, @JsonKey(name: 'created_at') this.createdAt, this.status, final  List<DetailImageDto>? images, this.contacts}): _images = images,super._();
  factory _AdDetailDto.fromJson(Map<String, dynamic> json) => _$AdDetailDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  String description;
@override final  String price;
@override@JsonKey(name: 'category') final  int categoryId;
@override@JsonKey(name: 'category_name') final  String? categoryName;
@override final  String? location;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override final  String? status;
 final  List<DetailImageDto>? _images;
@override List<DetailImageDto>? get images {
  final value = _images;
  if (value == null) return null;
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  ContactDto? contacts;

/// Create a copy of AdDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdDetailDtoCopyWith<_AdDetailDto> get copyWith => __$AdDetailDtoCopyWithImpl<_AdDetailDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdDetailDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdDetailDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.location, location) || other.location == location)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.contacts, contacts) || other.contacts == contacts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,description,price,categoryId,categoryName,location,createdAt,status,const DeepCollectionEquality().hash(_images),contacts);

@override
String toString() {
  return 'AdDetailDto(id: $id, title: $title, description: $description, price: $price, categoryId: $categoryId, categoryName: $categoryName, location: $location, createdAt: $createdAt, status: $status, images: $images, contacts: $contacts)';
}


}

/// @nodoc
abstract mixin class _$AdDetailDtoCopyWith<$Res> implements $AdDetailDtoCopyWith<$Res> {
  factory _$AdDetailDtoCopyWith(_AdDetailDto value, $Res Function(_AdDetailDto) _then) = __$AdDetailDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String description, String price,@JsonKey(name: 'category') int categoryId,@JsonKey(name: 'category_name') String? categoryName, String? location,@JsonKey(name: 'created_at') String? createdAt, String? status, List<DetailImageDto>? images, ContactDto? contacts
});


@override $ContactDtoCopyWith<$Res>? get contacts;

}
/// @nodoc
class __$AdDetailDtoCopyWithImpl<$Res>
    implements _$AdDetailDtoCopyWith<$Res> {
  __$AdDetailDtoCopyWithImpl(this._self, this._then);

  final _AdDetailDto _self;
  final $Res Function(_AdDetailDto) _then;

/// Create a copy of AdDetailDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? price = null,Object? categoryId = null,Object? categoryName = freezed,Object? location = freezed,Object? createdAt = freezed,Object? status = freezed,Object? images = freezed,Object? contacts = freezed,}) {
  return _then(_AdDetailDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,categoryName: freezed == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String?,images: freezed == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<DetailImageDto>?,contacts: freezed == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as ContactDto?,
  ));
}

/// Create a copy of AdDetailDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactDtoCopyWith<$Res>? get contacts {
    if (_self.contacts == null) {
    return null;
  }

  return $ContactDtoCopyWith<$Res>(_self.contacts!, (value) {
    return _then(_self.copyWith(contacts: value));
  });
}
}


/// @nodoc
mixin _$DetailImageDto {

 int get id; String get url;
/// Create a copy of DetailImageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailImageDtoCopyWith<DetailImageDto> get copyWith => _$DetailImageDtoCopyWithImpl<DetailImageDto>(this as DetailImageDto, _$identity);

  /// Serializes this DetailImageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailImageDto&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,url);

@override
String toString() {
  return 'DetailImageDto(id: $id, url: $url)';
}


}

/// @nodoc
abstract mixin class $DetailImageDtoCopyWith<$Res>  {
  factory $DetailImageDtoCopyWith(DetailImageDto value, $Res Function(DetailImageDto) _then) = _$DetailImageDtoCopyWithImpl;
@useResult
$Res call({
 int id, String url
});




}
/// @nodoc
class _$DetailImageDtoCopyWithImpl<$Res>
    implements $DetailImageDtoCopyWith<$Res> {
  _$DetailImageDtoCopyWithImpl(this._self, this._then);

  final DetailImageDto _self;
  final $Res Function(DetailImageDto) _then;

/// Create a copy of DetailImageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? url = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DetailImageDto].
extension DetailImageDtoPatterns on DetailImageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailImageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailImageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailImageDto value)  $default,){
final _that = this;
switch (_that) {
case _DetailImageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailImageDto value)?  $default,){
final _that = this;
switch (_that) {
case _DetailImageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetailImageDto() when $default != null:
return $default(_that.id,_that.url);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String url)  $default,) {final _that = this;
switch (_that) {
case _DetailImageDto():
return $default(_that.id,_that.url);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String url)?  $default,) {final _that = this;
switch (_that) {
case _DetailImageDto() when $default != null:
return $default(_that.id,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetailImageDto extends DetailImageDto {
  const _DetailImageDto({required this.id, required this.url}): super._();
  factory _DetailImageDto.fromJson(Map<String, dynamic> json) => _$DetailImageDtoFromJson(json);

@override final  int id;
@override final  String url;

/// Create a copy of DetailImageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailImageDtoCopyWith<_DetailImageDto> get copyWith => __$DetailImageDtoCopyWithImpl<_DetailImageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetailImageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailImageDto&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,url);

@override
String toString() {
  return 'DetailImageDto(id: $id, url: $url)';
}


}

/// @nodoc
abstract mixin class _$DetailImageDtoCopyWith<$Res> implements $DetailImageDtoCopyWith<$Res> {
  factory _$DetailImageDtoCopyWith(_DetailImageDto value, $Res Function(_DetailImageDto) _then) = __$DetailImageDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String url
});




}
/// @nodoc
class __$DetailImageDtoCopyWithImpl<$Res>
    implements _$DetailImageDtoCopyWith<$Res> {
  __$DetailImageDtoCopyWithImpl(this._self, this._then);

  final _DetailImageDto _self;
  final $Res Function(_DetailImageDto) _then;

/// Create a copy of DetailImageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? url = null,}) {
  return _then(_DetailImageDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ContactDto {

@JsonKey(name: 'user_name') String? get userName;@JsonKey(name: 'updated_at') String? get updatedAt;
/// Create a copy of ContactDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactDtoCopyWith<ContactDto> get copyWith => _$ContactDtoCopyWithImpl<ContactDto>(this as ContactDto, _$identity);

  /// Serializes this ContactDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactDto&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userName,updatedAt);

@override
String toString() {
  return 'ContactDto(userName: $userName, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ContactDtoCopyWith<$Res>  {
  factory $ContactDtoCopyWith(ContactDto value, $Res Function(ContactDto) _then) = _$ContactDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'user_name') String? userName,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class _$ContactDtoCopyWithImpl<$Res>
    implements $ContactDtoCopyWith<$Res> {
  _$ContactDtoCopyWithImpl(this._self, this._then);

  final ContactDto _self;
  final $Res Function(ContactDto) _then;

/// Create a copy of ContactDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userName = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactDto].
extension ContactDtoPatterns on ContactDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactDto value)  $default,){
final _that = this;
switch (_that) {
case _ContactDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactDto value)?  $default,){
final _that = this;
switch (_that) {
case _ContactDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_name')  String? userName, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactDto() when $default != null:
return $default(_that.userName,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'user_name')  String? userName, @JsonKey(name: 'updated_at')  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ContactDto():
return $default(_that.userName,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'user_name')  String? userName, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ContactDto() when $default != null:
return $default(_that.userName,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ContactDto extends ContactDto {
  const _ContactDto({@JsonKey(name: 'user_name') this.userName, @JsonKey(name: 'updated_at') this.updatedAt}): super._();
  factory _ContactDto.fromJson(Map<String, dynamic> json) => _$ContactDtoFromJson(json);

@override@JsonKey(name: 'user_name') final  String? userName;
@override@JsonKey(name: 'updated_at') final  String? updatedAt;

/// Create a copy of ContactDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactDtoCopyWith<_ContactDto> get copyWith => __$ContactDtoCopyWithImpl<_ContactDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactDto&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userName,updatedAt);

@override
String toString() {
  return 'ContactDto(userName: $userName, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ContactDtoCopyWith<$Res> implements $ContactDtoCopyWith<$Res> {
  factory _$ContactDtoCopyWith(_ContactDto value, $Res Function(_ContactDto) _then) = __$ContactDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'user_name') String? userName,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class __$ContactDtoCopyWithImpl<$Res>
    implements _$ContactDtoCopyWith<$Res> {
  __$ContactDtoCopyWithImpl(this._self, this._then);

  final _ContactDto _self;
  final $Res Function(_ContactDto) _then;

/// Create a copy of ContactDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userName = freezed,Object? updatedAt = freezed,}) {
  return _then(_ContactDto(
userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
