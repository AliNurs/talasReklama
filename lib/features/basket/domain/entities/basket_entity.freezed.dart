// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$BasketEntity {
  int get id => throw _privateConstructorUsedError;
  int get basketId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  String get imageUrl => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String get createdAt => throw _privateConstructorUsedError;
  String? get userPhone => throw _privateConstructorUsedError;

  /// Create a copy of BasketEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BasketEntityCopyWith<BasketEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketEntityCopyWith<$Res> {
  factory $BasketEntityCopyWith(
    BasketEntity value,
    $Res Function(BasketEntity) then,
  ) = _$BasketEntityCopyWithImpl<$Res, BasketEntity>;
  @useResult
  $Res call({
    int id,
    int basketId,
    String title,
    String description,
    String price,
    String imageUrl,
    String location,
    String createdAt,
    String? userPhone,
  });
}

/// @nodoc
class _$BasketEntityCopyWithImpl<$Res, $Val extends BasketEntity>
    implements $BasketEntityCopyWith<$Res> {
  _$BasketEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BasketEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? basketId = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? imageUrl = null,
    Object? location = null,
    Object? createdAt = null,
    Object? userPhone = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            basketId: null == basketId
                ? _value.basketId
                : basketId // ignore: cast_nullable_to_non_nullable
                      as int,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as String,
            imageUrl: null == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            userPhone: freezed == userPhone
                ? _value.userPhone
                : userPhone // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BasketEntityImplCopyWith<$Res>
    implements $BasketEntityCopyWith<$Res> {
  factory _$$BasketEntityImplCopyWith(
    _$BasketEntityImpl value,
    $Res Function(_$BasketEntityImpl) then,
  ) = __$$BasketEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int basketId,
    String title,
    String description,
    String price,
    String imageUrl,
    String location,
    String createdAt,
    String? userPhone,
  });
}

/// @nodoc
class __$$BasketEntityImplCopyWithImpl<$Res>
    extends _$BasketEntityCopyWithImpl<$Res, _$BasketEntityImpl>
    implements _$$BasketEntityImplCopyWith<$Res> {
  __$$BasketEntityImplCopyWithImpl(
    _$BasketEntityImpl _value,
    $Res Function(_$BasketEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BasketEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? basketId = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? imageUrl = null,
    Object? location = null,
    Object? createdAt = null,
    Object? userPhone = freezed,
  }) {
    return _then(
      _$BasketEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        basketId: null == basketId
            ? _value.basketId
            : basketId // ignore: cast_nullable_to_non_nullable
                  as int,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as String,
        imageUrl: null == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        userPhone: freezed == userPhone
            ? _value.userPhone
            : userPhone // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$BasketEntityImpl implements _BasketEntity {
  const _$BasketEntityImpl({
    required this.id,
    required this.basketId,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.location,
    required this.createdAt,
    this.userPhone,
  });

  @override
  final int id;
  @override
  final int basketId;
  @override
  final String title;
  @override
  final String description;
  @override
  final String price;
  @override
  final String imageUrl;
  @override
  final String location;
  @override
  final String createdAt;
  @override
  final String? userPhone;

  @override
  String toString() {
    return 'BasketEntity(id: $id, basketId: $basketId, title: $title, description: $description, price: $price, imageUrl: $imageUrl, location: $location, createdAt: $createdAt, userPhone: $userPhone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.basketId, basketId) ||
                other.basketId == basketId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.userPhone, userPhone) ||
                other.userPhone == userPhone));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    basketId,
    title,
    description,
    price,
    imageUrl,
    location,
    createdAt,
    userPhone,
  );

  /// Create a copy of BasketEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketEntityImplCopyWith<_$BasketEntityImpl> get copyWith =>
      __$$BasketEntityImplCopyWithImpl<_$BasketEntityImpl>(this, _$identity);
}

abstract class _BasketEntity implements BasketEntity {
  const factory _BasketEntity({
    required final int id,
    required final int basketId,
    required final String title,
    required final String description,
    required final String price,
    required final String imageUrl,
    required final String location,
    required final String createdAt,
    final String? userPhone,
  }) = _$BasketEntityImpl;

  @override
  int get id;
  @override
  int get basketId;
  @override
  String get title;
  @override
  String get description;
  @override
  String get price;
  @override
  String get imageUrl;
  @override
  String get location;
  @override
  String get createdAt;
  @override
  String? get userPhone;

  /// Create a copy of BasketEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BasketEntityImplCopyWith<_$BasketEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
