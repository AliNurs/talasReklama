// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ads_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AdsEvent()';
}


}

/// @nodoc
class $AdsEventCopyWith<$Res>  {
$AdsEventCopyWith(AdsEvent _, $Res Function(AdsEvent) __);
}


/// Adds pattern-matching-related methods to [AdsEvent].
extension AdsEventPatterns on AdsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _FavoriteToggled value)?  favoriteToggled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _FavoriteToggled value)  favoriteToggled,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _FavoriteToggled():
return favoriteToggled(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _FavoriteToggled value)?  favoriteToggled,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( String adId)?  favoriteToggled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.adId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( String adId)  favoriteToggled,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _FavoriteToggled():
return favoriteToggled(_that.adId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( String adId)?  favoriteToggled,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _FavoriteToggled() when favoriteToggled != null:
return favoriteToggled(_that.adId);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements AdsEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AdsEvent.started()';
}


}




/// @nodoc


class _FavoriteToggled implements AdsEvent {
  const _FavoriteToggled(this.adId);
  

 final  String adId;

/// Create a copy of AdsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavoriteToggledCopyWith<_FavoriteToggled> get copyWith => __$FavoriteToggledCopyWithImpl<_FavoriteToggled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavoriteToggled&&(identical(other.adId, adId) || other.adId == adId));
}


@override
int get hashCode => Object.hash(runtimeType,adId);

@override
String toString() {
  return 'AdsEvent.favoriteToggled(adId: $adId)';
}


}

/// @nodoc
abstract mixin class _$FavoriteToggledCopyWith<$Res> implements $AdsEventCopyWith<$Res> {
  factory _$FavoriteToggledCopyWith(_FavoriteToggled value, $Res Function(_FavoriteToggled) _then) = __$FavoriteToggledCopyWithImpl;
@useResult
$Res call({
 String adId
});




}
/// @nodoc
class __$FavoriteToggledCopyWithImpl<$Res>
    implements _$FavoriteToggledCopyWith<$Res> {
  __$FavoriteToggledCopyWithImpl(this._self, this._then);

  final _FavoriteToggled _self;
  final $Res Function(_FavoriteToggled) _then;

/// Create a copy of AdsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? adId = null,}) {
  return _then(_FavoriteToggled(
null == adId ? _self.adId : adId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
