// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ad_detail_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdDetailEntity {

 int get id; String get title; String get description; String get price; int get categoryId; String? get categoryName; String? get location; String? get createdAt; String? get status; List<DetailImageEntity>? get images; ContactEntity? get contacts;
/// Create a copy of AdDetailEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdDetailEntityCopyWith<AdDetailEntity> get copyWith => _$AdDetailEntityCopyWithImpl<AdDetailEntity>(this as AdDetailEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdDetailEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.location, location) || other.location == location)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.images, images)&&(identical(other.contacts, contacts) || other.contacts == contacts));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,price,categoryId,categoryName,location,createdAt,status,const DeepCollectionEquality().hash(images),contacts);

@override
String toString() {
  return 'AdDetailEntity(id: $id, title: $title, description: $description, price: $price, categoryId: $categoryId, categoryName: $categoryName, location: $location, createdAt: $createdAt, status: $status, images: $images, contacts: $contacts)';
}


}

/// @nodoc
abstract mixin class $AdDetailEntityCopyWith<$Res>  {
  factory $AdDetailEntityCopyWith(AdDetailEntity value, $Res Function(AdDetailEntity) _then) = _$AdDetailEntityCopyWithImpl;
@useResult
$Res call({
 int id, String title, String description, String price, int categoryId, String? categoryName, String? location, String? createdAt, String? status, List<DetailImageEntity>? images, ContactEntity? contacts
});


$ContactEntityCopyWith<$Res>? get contacts;

}
/// @nodoc
class _$AdDetailEntityCopyWithImpl<$Res>
    implements $AdDetailEntityCopyWith<$Res> {
  _$AdDetailEntityCopyWithImpl(this._self, this._then);

  final AdDetailEntity _self;
  final $Res Function(AdDetailEntity) _then;

/// Create a copy of AdDetailEntity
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
as List<DetailImageEntity>?,contacts: freezed == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as ContactEntity?,
  ));
}
/// Create a copy of AdDetailEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactEntityCopyWith<$Res>? get contacts {
    if (_self.contacts == null) {
    return null;
  }

  return $ContactEntityCopyWith<$Res>(_self.contacts!, (value) {
    return _then(_self.copyWith(contacts: value));
  });
}
}


/// Adds pattern-matching-related methods to [AdDetailEntity].
extension AdDetailEntityPatterns on AdDetailEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdDetailEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdDetailEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdDetailEntity value)  $default,){
final _that = this;
switch (_that) {
case _AdDetailEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdDetailEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AdDetailEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String price,  int categoryId,  String? categoryName,  String? location,  String? createdAt,  String? status,  List<DetailImageEntity>? images,  ContactEntity? contacts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdDetailEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String description,  String price,  int categoryId,  String? categoryName,  String? location,  String? createdAt,  String? status,  List<DetailImageEntity>? images,  ContactEntity? contacts)  $default,) {final _that = this;
switch (_that) {
case _AdDetailEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String description,  String price,  int categoryId,  String? categoryName,  String? location,  String? createdAt,  String? status,  List<DetailImageEntity>? images,  ContactEntity? contacts)?  $default,) {final _that = this;
switch (_that) {
case _AdDetailEntity() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.price,_that.categoryId,_that.categoryName,_that.location,_that.createdAt,_that.status,_that.images,_that.contacts);case _:
  return null;

}
}

}

/// @nodoc


class _AdDetailEntity implements AdDetailEntity {
  const _AdDetailEntity({required this.id, required this.title, required this.description, required this.price, required this.categoryId, this.categoryName, this.location, this.createdAt, this.status, final  List<DetailImageEntity>? images, this.contacts}): _images = images;
  

@override final  int id;
@override final  String title;
@override final  String description;
@override final  String price;
@override final  int categoryId;
@override final  String? categoryName;
@override final  String? location;
@override final  String? createdAt;
@override final  String? status;
 final  List<DetailImageEntity>? _images;
@override List<DetailImageEntity>? get images {
  final value = _images;
  if (value == null) return null;
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  ContactEntity? contacts;

/// Create a copy of AdDetailEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdDetailEntityCopyWith<_AdDetailEntity> get copyWith => __$AdDetailEntityCopyWithImpl<_AdDetailEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdDetailEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.location, location) || other.location == location)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._images, _images)&&(identical(other.contacts, contacts) || other.contacts == contacts));
}


@override
int get hashCode => Object.hash(runtimeType,id,title,description,price,categoryId,categoryName,location,createdAt,status,const DeepCollectionEquality().hash(_images),contacts);

@override
String toString() {
  return 'AdDetailEntity(id: $id, title: $title, description: $description, price: $price, categoryId: $categoryId, categoryName: $categoryName, location: $location, createdAt: $createdAt, status: $status, images: $images, contacts: $contacts)';
}


}

/// @nodoc
abstract mixin class _$AdDetailEntityCopyWith<$Res> implements $AdDetailEntityCopyWith<$Res> {
  factory _$AdDetailEntityCopyWith(_AdDetailEntity value, $Res Function(_AdDetailEntity) _then) = __$AdDetailEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String description, String price, int categoryId, String? categoryName, String? location, String? createdAt, String? status, List<DetailImageEntity>? images, ContactEntity? contacts
});


@override $ContactEntityCopyWith<$Res>? get contacts;

}
/// @nodoc
class __$AdDetailEntityCopyWithImpl<$Res>
    implements _$AdDetailEntityCopyWith<$Res> {
  __$AdDetailEntityCopyWithImpl(this._self, this._then);

  final _AdDetailEntity _self;
  final $Res Function(_AdDetailEntity) _then;

/// Create a copy of AdDetailEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? price = null,Object? categoryId = null,Object? categoryName = freezed,Object? location = freezed,Object? createdAt = freezed,Object? status = freezed,Object? images = freezed,Object? contacts = freezed,}) {
  return _then(_AdDetailEntity(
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
as List<DetailImageEntity>?,contacts: freezed == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as ContactEntity?,
  ));
}

/// Create a copy of AdDetailEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactEntityCopyWith<$Res>? get contacts {
    if (_self.contacts == null) {
    return null;
  }

  return $ContactEntityCopyWith<$Res>(_self.contacts!, (value) {
    return _then(_self.copyWith(contacts: value));
  });
}
}

/// @nodoc
mixin _$DetailImageEntity {

 int get id; String get url;
/// Create a copy of DetailImageEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailImageEntityCopyWith<DetailImageEntity> get copyWith => _$DetailImageEntityCopyWithImpl<DetailImageEntity>(this as DetailImageEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailImageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode => Object.hash(runtimeType,id,url);

@override
String toString() {
  return 'DetailImageEntity(id: $id, url: $url)';
}


}

/// @nodoc
abstract mixin class $DetailImageEntityCopyWith<$Res>  {
  factory $DetailImageEntityCopyWith(DetailImageEntity value, $Res Function(DetailImageEntity) _then) = _$DetailImageEntityCopyWithImpl;
@useResult
$Res call({
 int id, String url
});




}
/// @nodoc
class _$DetailImageEntityCopyWithImpl<$Res>
    implements $DetailImageEntityCopyWith<$Res> {
  _$DetailImageEntityCopyWithImpl(this._self, this._then);

  final DetailImageEntity _self;
  final $Res Function(DetailImageEntity) _then;

/// Create a copy of DetailImageEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? url = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DetailImageEntity].
extension DetailImageEntityPatterns on DetailImageEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailImageEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailImageEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailImageEntity value)  $default,){
final _that = this;
switch (_that) {
case _DetailImageEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailImageEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DetailImageEntity() when $default != null:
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
case _DetailImageEntity() when $default != null:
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
case _DetailImageEntity():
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
case _DetailImageEntity() when $default != null:
return $default(_that.id,_that.url);case _:
  return null;

}
}

}

/// @nodoc


class _DetailImageEntity implements DetailImageEntity {
  const _DetailImageEntity({required this.id, required this.url});
  

@override final  int id;
@override final  String url;

/// Create a copy of DetailImageEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailImageEntityCopyWith<_DetailImageEntity> get copyWith => __$DetailImageEntityCopyWithImpl<_DetailImageEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailImageEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url));
}


@override
int get hashCode => Object.hash(runtimeType,id,url);

@override
String toString() {
  return 'DetailImageEntity(id: $id, url: $url)';
}


}

/// @nodoc
abstract mixin class _$DetailImageEntityCopyWith<$Res> implements $DetailImageEntityCopyWith<$Res> {
  factory _$DetailImageEntityCopyWith(_DetailImageEntity value, $Res Function(_DetailImageEntity) _then) = __$DetailImageEntityCopyWithImpl;
@override @useResult
$Res call({
 int id, String url
});




}
/// @nodoc
class __$DetailImageEntityCopyWithImpl<$Res>
    implements _$DetailImageEntityCopyWith<$Res> {
  __$DetailImageEntityCopyWithImpl(this._self, this._then);

  final _DetailImageEntity _self;
  final $Res Function(_DetailImageEntity) _then;

/// Create a copy of DetailImageEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? url = null,}) {
  return _then(_DetailImageEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ContactEntity {

 String? get userName; String? get updatedAt;
/// Create a copy of ContactEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactEntityCopyWith<ContactEntity> get copyWith => _$ContactEntityCopyWithImpl<ContactEntity>(this as ContactEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactEntity&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,userName,updatedAt);

@override
String toString() {
  return 'ContactEntity(userName: $userName, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ContactEntityCopyWith<$Res>  {
  factory $ContactEntityCopyWith(ContactEntity value, $Res Function(ContactEntity) _then) = _$ContactEntityCopyWithImpl;
@useResult
$Res call({
 String? userName, String? updatedAt
});




}
/// @nodoc
class _$ContactEntityCopyWithImpl<$Res>
    implements $ContactEntityCopyWith<$Res> {
  _$ContactEntityCopyWithImpl(this._self, this._then);

  final ContactEntity _self;
  final $Res Function(ContactEntity) _then;

/// Create a copy of ContactEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userName = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ContactEntity].
extension ContactEntityPatterns on ContactEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactEntity value)  $default,){
final _that = this;
switch (_that) {
case _ContactEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ContactEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? userName,  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactEntity() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? userName,  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ContactEntity():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? userName,  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ContactEntity() when $default != null:
return $default(_that.userName,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _ContactEntity implements ContactEntity {
  const _ContactEntity({this.userName, this.updatedAt});
  

@override final  String? userName;
@override final  String? updatedAt;

/// Create a copy of ContactEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactEntityCopyWith<_ContactEntity> get copyWith => __$ContactEntityCopyWithImpl<_ContactEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactEntity&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode => Object.hash(runtimeType,userName,updatedAt);

@override
String toString() {
  return 'ContactEntity(userName: $userName, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ContactEntityCopyWith<$Res> implements $ContactEntityCopyWith<$Res> {
  factory _$ContactEntityCopyWith(_ContactEntity value, $Res Function(_ContactEntity) _then) = __$ContactEntityCopyWithImpl;
@override @useResult
$Res call({
 String? userName, String? updatedAt
});




}
/// @nodoc
class __$ContactEntityCopyWithImpl<$Res>
    implements _$ContactEntityCopyWith<$Res> {
  __$ContactEntityCopyWithImpl(this._self, this._then);

  final _ContactEntity _self;
  final $Res Function(_ContactEntity) _then;

/// Create a copy of ContactEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userName = freezed,Object? updatedAt = freezed,}) {
  return _then(_ContactEntity(
userName: freezed == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
