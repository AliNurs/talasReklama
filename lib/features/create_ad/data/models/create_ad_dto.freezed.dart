// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_ad_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CreateAdDto _$CreateAdDtoFromJson(Map<String, dynamic> json) {
  return _CreateAdDto.fromJson(json);
}

/// @nodoc
mixin _$CreateAdDto {
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  int get category => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'images')
  List<String> get imagePaths => throw _privateConstructorUsedError;

  /// Serializes this CreateAdDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateAdDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateAdDtoCopyWith<CreateAdDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateAdDtoCopyWith<$Res> {
  factory $CreateAdDtoCopyWith(
    CreateAdDto value,
    $Res Function(CreateAdDto) then,
  ) = _$CreateAdDtoCopyWithImpl<$Res, CreateAdDto>;
  @useResult
  $Res call({
    String title,
    String description,
    String price,
    int category,
    String location,
    @JsonKey(name: 'images') List<String> imagePaths,
  });
}

/// @nodoc
class _$CreateAdDtoCopyWithImpl<$Res, $Val extends CreateAdDto>
    implements $CreateAdDtoCopyWith<$Res> {
  _$CreateAdDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateAdDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? category = null,
    Object? location = null,
    Object? imagePaths = null,
  }) {
    return _then(
      _value.copyWith(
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
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as int,
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String,
            imagePaths: null == imagePaths
                ? _value.imagePaths
                : imagePaths // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateAdDtoImplCopyWith<$Res>
    implements $CreateAdDtoCopyWith<$Res> {
  factory _$$CreateAdDtoImplCopyWith(
    _$CreateAdDtoImpl value,
    $Res Function(_$CreateAdDtoImpl) then,
  ) = __$$CreateAdDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String title,
    String description,
    String price,
    int category,
    String location,
    @JsonKey(name: 'images') List<String> imagePaths,
  });
}

/// @nodoc
class __$$CreateAdDtoImplCopyWithImpl<$Res>
    extends _$CreateAdDtoCopyWithImpl<$Res, _$CreateAdDtoImpl>
    implements _$$CreateAdDtoImplCopyWith<$Res> {
  __$$CreateAdDtoImplCopyWithImpl(
    _$CreateAdDtoImpl _value,
    $Res Function(_$CreateAdDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateAdDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? category = null,
    Object? location = null,
    Object? imagePaths = null,
  }) {
    return _then(
      _$CreateAdDtoImpl(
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
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as int,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String,
        imagePaths: null == imagePaths
            ? _value._imagePaths
            : imagePaths // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateAdDtoImpl implements _CreateAdDto {
  const _$CreateAdDtoImpl({
    required this.title,
    required this.description,
    required this.price,
    required this.category,
    required this.location,
    @JsonKey(name: 'images') required final List<String> imagePaths,
  }) : _imagePaths = imagePaths;

  factory _$CreateAdDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateAdDtoImplFromJson(json);

  @override
  final String title;
  @override
  final String description;
  @override
  final String price;
  @override
  final int category;
  @override
  final String location;
  final List<String> _imagePaths;
  @override
  @JsonKey(name: 'images')
  List<String> get imagePaths {
    if (_imagePaths is EqualUnmodifiableListView) return _imagePaths;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_imagePaths);
  }

  @override
  String toString() {
    return 'CreateAdDto(title: $title, description: $description, price: $price, category: $category, location: $location, imagePaths: $imagePaths)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateAdDtoImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.location, location) ||
                other.location == location) &&
            const DeepCollectionEquality().equals(
              other._imagePaths,
              _imagePaths,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    title,
    description,
    price,
    category,
    location,
    const DeepCollectionEquality().hash(_imagePaths),
  );

  /// Create a copy of CreateAdDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateAdDtoImplCopyWith<_$CreateAdDtoImpl> get copyWith =>
      __$$CreateAdDtoImplCopyWithImpl<_$CreateAdDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateAdDtoImplToJson(this);
  }
}

abstract class _CreateAdDto implements CreateAdDto {
  const factory _CreateAdDto({
    required final String title,
    required final String description,
    required final String price,
    required final int category,
    required final String location,
    @JsonKey(name: 'images') required final List<String> imagePaths,
  }) = _$CreateAdDtoImpl;

  factory _CreateAdDto.fromJson(Map<String, dynamic> json) =
      _$CreateAdDtoImpl.fromJson;

  @override
  String get title;
  @override
  String get description;
  @override
  String get price;
  @override
  int get category;
  @override
  String get location;
  @override
  @JsonKey(name: 'images')
  List<String> get imagePaths;

  /// Create a copy of CreateAdDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateAdDtoImplCopyWith<_$CreateAdDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
