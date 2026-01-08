// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_ad_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateAdDto {

 String get title; String get description; String get price; int get category; String get location;@JsonKey(name: 'images') List<String> get imagePaths;
/// Create a copy of CreateAdDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateAdDtoCopyWith<CreateAdDto> get copyWith => _$CreateAdDtoCopyWithImpl<CreateAdDto>(this as CreateAdDto, _$identity);

  /// Serializes this CreateAdDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateAdDto&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other.imagePaths, imagePaths));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,price,category,location,const DeepCollectionEquality().hash(imagePaths));

@override
String toString() {
  return 'CreateAdDto(title: $title, description: $description, price: $price, category: $category, location: $location, imagePaths: $imagePaths)';
}


}

/// @nodoc
abstract mixin class $CreateAdDtoCopyWith<$Res>  {
  factory $CreateAdDtoCopyWith(CreateAdDto value, $Res Function(CreateAdDto) _then) = _$CreateAdDtoCopyWithImpl;
@useResult
$Res call({
 String title, String description, String price, int category, String location,@JsonKey(name: 'images') List<String> imagePaths
});




}
/// @nodoc
class _$CreateAdDtoCopyWithImpl<$Res>
    implements $CreateAdDtoCopyWith<$Res> {
  _$CreateAdDtoCopyWithImpl(this._self, this._then);

  final CreateAdDto _self;
  final $Res Function(CreateAdDto) _then;

/// Create a copy of CreateAdDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? description = null,Object? price = null,Object? category = null,Object? location = null,Object? imagePaths = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,imagePaths: null == imagePaths ? _self.imagePaths : imagePaths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateAdDto].
extension CreateAdDtoPatterns on CreateAdDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateAdDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateAdDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateAdDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateAdDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateAdDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateAdDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String description,  String price,  int category,  String location, @JsonKey(name: 'images')  List<String> imagePaths)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateAdDto() when $default != null:
return $default(_that.title,_that.description,_that.price,_that.category,_that.location,_that.imagePaths);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String description,  String price,  int category,  String location, @JsonKey(name: 'images')  List<String> imagePaths)  $default,) {final _that = this;
switch (_that) {
case _CreateAdDto():
return $default(_that.title,_that.description,_that.price,_that.category,_that.location,_that.imagePaths);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String description,  String price,  int category,  String location, @JsonKey(name: 'images')  List<String> imagePaths)?  $default,) {final _that = this;
switch (_that) {
case _CreateAdDto() when $default != null:
return $default(_that.title,_that.description,_that.price,_that.category,_that.location,_that.imagePaths);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateAdDto implements CreateAdDto {
  const _CreateAdDto({required this.title, required this.description, required this.price, required this.category, required this.location, @JsonKey(name: 'images') required final  List<String> imagePaths}): _imagePaths = imagePaths;
  factory _CreateAdDto.fromJson(Map<String, dynamic> json) => _$CreateAdDtoFromJson(json);

@override final  String title;
@override final  String description;
@override final  String price;
@override final  int category;
@override final  String location;
 final  List<String> _imagePaths;
@override@JsonKey(name: 'images') List<String> get imagePaths {
  if (_imagePaths is EqualUnmodifiableListView) return _imagePaths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imagePaths);
}


/// Create a copy of CreateAdDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateAdDtoCopyWith<_CreateAdDto> get copyWith => __$CreateAdDtoCopyWithImpl<_CreateAdDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateAdDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateAdDto&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.category, category) || other.category == category)&&(identical(other.location, location) || other.location == location)&&const DeepCollectionEquality().equals(other._imagePaths, _imagePaths));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,description,price,category,location,const DeepCollectionEquality().hash(_imagePaths));

@override
String toString() {
  return 'CreateAdDto(title: $title, description: $description, price: $price, category: $category, location: $location, imagePaths: $imagePaths)';
}


}

/// @nodoc
abstract mixin class _$CreateAdDtoCopyWith<$Res> implements $CreateAdDtoCopyWith<$Res> {
  factory _$CreateAdDtoCopyWith(_CreateAdDto value, $Res Function(_CreateAdDto) _then) = __$CreateAdDtoCopyWithImpl;
@override @useResult
$Res call({
 String title, String description, String price, int category, String location,@JsonKey(name: 'images') List<String> imagePaths
});




}
/// @nodoc
class __$CreateAdDtoCopyWithImpl<$Res>
    implements _$CreateAdDtoCopyWith<$Res> {
  __$CreateAdDtoCopyWithImpl(this._self, this._then);

  final _CreateAdDto _self;
  final $Res Function(_CreateAdDto) _then;

/// Create a copy of CreateAdDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? description = null,Object? price = null,Object? category = null,Object? location = null,Object? imagePaths = null,}) {
  return _then(_CreateAdDto(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int,location: null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String,imagePaths: null == imagePaths ? _self._imagePaths : imagePaths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
