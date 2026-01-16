// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'basket_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

BasketDto _$BasketDtoFromJson(Map<String, dynamic> json) {
  return _BasketDto.fromJson(json);
}

/// @nodoc
mixin _$BasketDto {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'announcement')
  BasketAnnouncementDto get announcement => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'user_id')
  int get userId => throw _privateConstructorUsedError;

  /// Serializes this BasketDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BasketDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BasketDtoCopyWith<BasketDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketDtoCopyWith<$Res> {
  factory $BasketDtoCopyWith(BasketDto value, $Res Function(BasketDto) then) =
      _$BasketDtoCopyWithImpl<$Res, BasketDto>;
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'announcement') BasketAnnouncementDto announcement,
    @JsonKey(name: 'created_at') String createdAt,
    @JsonKey(name: 'user_id') int userId,
  });

  $BasketAnnouncementDtoCopyWith<$Res> get announcement;
}

/// @nodoc
class _$BasketDtoCopyWithImpl<$Res, $Val extends BasketDto>
    implements $BasketDtoCopyWith<$Res> {
  _$BasketDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BasketDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? announcement = null,
    Object? createdAt = null,
    Object? userId = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            announcement: null == announcement
                ? _value.announcement
                : announcement // ignore: cast_nullable_to_non_nullable
                      as BasketAnnouncementDto,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            userId: null == userId
                ? _value.userId
                : userId // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }

  /// Create a copy of BasketDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BasketAnnouncementDtoCopyWith<$Res> get announcement {
    return $BasketAnnouncementDtoCopyWith<$Res>(_value.announcement, (value) {
      return _then(_value.copyWith(announcement: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BasketDtoImplCopyWith<$Res>
    implements $BasketDtoCopyWith<$Res> {
  factory _$$BasketDtoImplCopyWith(
    _$BasketDtoImpl value,
    $Res Function(_$BasketDtoImpl) then,
  ) = __$$BasketDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    @JsonKey(name: 'announcement') BasketAnnouncementDto announcement,
    @JsonKey(name: 'created_at') String createdAt,
    @JsonKey(name: 'user_id') int userId,
  });

  @override
  $BasketAnnouncementDtoCopyWith<$Res> get announcement;
}

/// @nodoc
class __$$BasketDtoImplCopyWithImpl<$Res>
    extends _$BasketDtoCopyWithImpl<$Res, _$BasketDtoImpl>
    implements _$$BasketDtoImplCopyWith<$Res> {
  __$$BasketDtoImplCopyWithImpl(
    _$BasketDtoImpl _value,
    $Res Function(_$BasketDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BasketDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? announcement = null,
    Object? createdAt = null,
    Object? userId = null,
  }) {
    return _then(
      _$BasketDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        announcement: null == announcement
            ? _value.announcement
            : announcement // ignore: cast_nullable_to_non_nullable
                  as BasketAnnouncementDto,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        userId: null == userId
            ? _value.userId
            : userId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BasketDtoImpl extends _BasketDto {
  const _$BasketDtoImpl({
    required this.id,
    @JsonKey(name: 'announcement') required this.announcement,
    @JsonKey(name: 'created_at') required this.createdAt,
    @JsonKey(name: 'user_id') required this.userId,
  }) : super._();

  factory _$BasketDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$BasketDtoImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'announcement')
  final BasketAnnouncementDto announcement;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  @JsonKey(name: 'user_id')
  final int userId;

  @override
  String toString() {
    return 'BasketDto(id: $id, announcement: $announcement, createdAt: $createdAt, userId: $userId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.announcement, announcement) ||
                other.announcement == announcement) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.userId, userId) || other.userId == userId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, announcement, createdAt, userId);

  /// Create a copy of BasketDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketDtoImplCopyWith<_$BasketDtoImpl> get copyWith =>
      __$$BasketDtoImplCopyWithImpl<_$BasketDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BasketDtoImplToJson(this);
  }
}

abstract class _BasketDto extends BasketDto {
  const factory _BasketDto({
    required final int id,
    @JsonKey(name: 'announcement')
    required final BasketAnnouncementDto announcement,
    @JsonKey(name: 'created_at') required final String createdAt,
    @JsonKey(name: 'user_id') required final int userId,
  }) = _$BasketDtoImpl;
  const _BasketDto._() : super._();

  factory _BasketDto.fromJson(Map<String, dynamic> json) =
      _$BasketDtoImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'announcement')
  BasketAnnouncementDto get announcement;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  @JsonKey(name: 'user_id')
  int get userId;

  /// Create a copy of BasketDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BasketDtoImplCopyWith<_$BasketDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BasketAnnouncementDto _$BasketAnnouncementDtoFromJson(
  Map<String, dynamic> json,
) {
  return _BasketAnnouncementDto.fromJson(json);
}

/// @nodoc
mixin _$BasketAnnouncementDto {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  @JsonKey(name: 'category')
  int get category => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_name')
  String get categoryName => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String get createdAt => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<String> get images => throw _privateConstructorUsedError;
  @JsonKey(name: 'user')
  BasketUserDto get user => throw _privateConstructorUsedError;

  /// Serializes this BasketAnnouncementDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BasketAnnouncementDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BasketAnnouncementDtoCopyWith<BasketAnnouncementDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketAnnouncementDtoCopyWith<$Res> {
  factory $BasketAnnouncementDtoCopyWith(
    BasketAnnouncementDto value,
    $Res Function(BasketAnnouncementDto) then,
  ) = _$BasketAnnouncementDtoCopyWithImpl<$Res, BasketAnnouncementDto>;
  @useResult
  $Res call({
    int id,
    String title,
    String description,
    String price,
    @JsonKey(name: 'category') int category,
    @JsonKey(name: 'category_name') String categoryName,
    String location,
    @JsonKey(name: 'created_at') String createdAt,
    String status,
    List<String> images,
    @JsonKey(name: 'user') BasketUserDto user,
  });

  $BasketUserDtoCopyWith<$Res> get user;
}

/// @nodoc
class _$BasketAnnouncementDtoCopyWithImpl<
  $Res,
  $Val extends BasketAnnouncementDto
>
    implements $BasketAnnouncementDtoCopyWith<$Res> {
  _$BasketAnnouncementDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BasketAnnouncementDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? category = null,
    Object? categoryName = null,
    Object? location = null,
    Object? createdAt = null,
    Object? status = null,
    Object? images = null,
    Object? user = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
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
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as int,
            categoryName: null == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String,
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            images: null == images
                ? _value.images
                : images // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            user: null == user
                ? _value.user
                : user // ignore: cast_nullable_to_non_nullable
                      as BasketUserDto,
          )
          as $Val,
    );
  }

  /// Create a copy of BasketAnnouncementDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BasketUserDtoCopyWith<$Res> get user {
    return $BasketUserDtoCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BasketAnnouncementDtoImplCopyWith<$Res>
    implements $BasketAnnouncementDtoCopyWith<$Res> {
  factory _$$BasketAnnouncementDtoImplCopyWith(
    _$BasketAnnouncementDtoImpl value,
    $Res Function(_$BasketAnnouncementDtoImpl) then,
  ) = __$$BasketAnnouncementDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String description,
    String price,
    @JsonKey(name: 'category') int category,
    @JsonKey(name: 'category_name') String categoryName,
    String location,
    @JsonKey(name: 'created_at') String createdAt,
    String status,
    List<String> images,
    @JsonKey(name: 'user') BasketUserDto user,
  });

  @override
  $BasketUserDtoCopyWith<$Res> get user;
}

/// @nodoc
class __$$BasketAnnouncementDtoImplCopyWithImpl<$Res>
    extends
        _$BasketAnnouncementDtoCopyWithImpl<$Res, _$BasketAnnouncementDtoImpl>
    implements _$$BasketAnnouncementDtoImplCopyWith<$Res> {
  __$$BasketAnnouncementDtoImplCopyWithImpl(
    _$BasketAnnouncementDtoImpl _value,
    $Res Function(_$BasketAnnouncementDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BasketAnnouncementDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? category = null,
    Object? categoryName = null,
    Object? location = null,
    Object? createdAt = null,
    Object? status = null,
    Object? images = null,
    Object? user = null,
  }) {
    return _then(
      _$BasketAnnouncementDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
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
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as int,
        categoryName: null == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        images: null == images
            ? _value._images
            : images // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        user: null == user
            ? _value.user
            : user // ignore: cast_nullable_to_non_nullable
                  as BasketUserDto,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BasketAnnouncementDtoImpl implements _BasketAnnouncementDto {
  const _$BasketAnnouncementDtoImpl({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    @JsonKey(name: 'category') required this.category,
    @JsonKey(name: 'category_name') required this.categoryName,
    required this.location,
    @JsonKey(name: 'created_at') required this.createdAt,
    required this.status,
    required final List<String> images,
    @JsonKey(name: 'user') required this.user,
  }) : _images = images;

  factory _$BasketAnnouncementDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$BasketAnnouncementDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String price;
  @override
  @JsonKey(name: 'category')
  final int category;
  @override
  @JsonKey(name: 'category_name')
  final String categoryName;
  @override
  final String location;
  @override
  @JsonKey(name: 'created_at')
  final String createdAt;
  @override
  final String status;
  final List<String> _images;
  @override
  List<String> get images {
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_images);
  }

  @override
  @JsonKey(name: 'user')
  final BasketUserDto user;

  @override
  String toString() {
    return 'BasketAnnouncementDto(id: $id, title: $title, description: $description, price: $price, category: $category, categoryName: $categoryName, location: $location, createdAt: $createdAt, status: $status, images: $images, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketAnnouncementDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    price,
    category,
    categoryName,
    location,
    createdAt,
    status,
    const DeepCollectionEquality().hash(_images),
    user,
  );

  /// Create a copy of BasketAnnouncementDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketAnnouncementDtoImplCopyWith<_$BasketAnnouncementDtoImpl>
  get copyWith =>
      __$$BasketAnnouncementDtoImplCopyWithImpl<_$BasketAnnouncementDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$BasketAnnouncementDtoImplToJson(this);
  }
}

abstract class _BasketAnnouncementDto implements BasketAnnouncementDto {
  const factory _BasketAnnouncementDto({
    required final int id,
    required final String title,
    required final String description,
    required final String price,
    @JsonKey(name: 'category') required final int category,
    @JsonKey(name: 'category_name') required final String categoryName,
    required final String location,
    @JsonKey(name: 'created_at') required final String createdAt,
    required final String status,
    required final List<String> images,
    @JsonKey(name: 'user') required final BasketUserDto user,
  }) = _$BasketAnnouncementDtoImpl;

  factory _BasketAnnouncementDto.fromJson(Map<String, dynamic> json) =
      _$BasketAnnouncementDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get price;
  @override
  @JsonKey(name: 'category')
  int get category;
  @override
  @JsonKey(name: 'category_name')
  String get categoryName;
  @override
  String get location;
  @override
  @JsonKey(name: 'created_at')
  String get createdAt;
  @override
  String get status;
  @override
  List<String> get images;
  @override
  @JsonKey(name: 'user')
  BasketUserDto get user;

  /// Create a copy of BasketAnnouncementDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BasketAnnouncementDtoImplCopyWith<_$BasketAnnouncementDtoImpl>
  get copyWith => throw _privateConstructorUsedError;
}

BasketUserDto _$BasketUserDtoFromJson(Map<String, dynamic> json) {
  return _BasketUserDto.fromJson(json);
}

/// @nodoc
mixin _$BasketUserDto {
  int get id => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get avatar => throw _privateConstructorUsedError;
  @JsonKey(name: 'tg_username')
  String? get tgUsername => throw _privateConstructorUsedError;

  /// Serializes this BasketUserDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BasketUserDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BasketUserDtoCopyWith<BasketUserDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BasketUserDtoCopyWith<$Res> {
  factory $BasketUserDtoCopyWith(
    BasketUserDto value,
    $Res Function(BasketUserDto) then,
  ) = _$BasketUserDtoCopyWithImpl<$Res, BasketUserDto>;
  @useResult
  $Res call({
    int id,
    String? phone,
    String? avatar,
    @JsonKey(name: 'tg_username') String? tgUsername,
  });
}

/// @nodoc
class _$BasketUserDtoCopyWithImpl<$Res, $Val extends BasketUserDto>
    implements $BasketUserDtoCopyWith<$Res> {
  _$BasketUserDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BasketUserDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phone = freezed,
    Object? avatar = freezed,
    Object? tgUsername = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            phone: freezed == phone
                ? _value.phone
                : phone // ignore: cast_nullable_to_non_nullable
                      as String?,
            avatar: freezed == avatar
                ? _value.avatar
                : avatar // ignore: cast_nullable_to_non_nullable
                      as String?,
            tgUsername: freezed == tgUsername
                ? _value.tgUsername
                : tgUsername // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$BasketUserDtoImplCopyWith<$Res>
    implements $BasketUserDtoCopyWith<$Res> {
  factory _$$BasketUserDtoImplCopyWith(
    _$BasketUserDtoImpl value,
    $Res Function(_$BasketUserDtoImpl) then,
  ) = __$$BasketUserDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String? phone,
    String? avatar,
    @JsonKey(name: 'tg_username') String? tgUsername,
  });
}

/// @nodoc
class __$$BasketUserDtoImplCopyWithImpl<$Res>
    extends _$BasketUserDtoCopyWithImpl<$Res, _$BasketUserDtoImpl>
    implements _$$BasketUserDtoImplCopyWith<$Res> {
  __$$BasketUserDtoImplCopyWithImpl(
    _$BasketUserDtoImpl _value,
    $Res Function(_$BasketUserDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of BasketUserDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? phone = freezed,
    Object? avatar = freezed,
    Object? tgUsername = freezed,
  }) {
    return _then(
      _$BasketUserDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        phone: freezed == phone
            ? _value.phone
            : phone // ignore: cast_nullable_to_non_nullable
                  as String?,
        avatar: freezed == avatar
            ? _value.avatar
            : avatar // ignore: cast_nullable_to_non_nullable
                  as String?,
        tgUsername: freezed == tgUsername
            ? _value.tgUsername
            : tgUsername // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$BasketUserDtoImpl implements _BasketUserDto {
  const _$BasketUserDtoImpl({
    required this.id,
    this.phone,
    this.avatar,
    @JsonKey(name: 'tg_username') this.tgUsername,
  });

  factory _$BasketUserDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$BasketUserDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String? phone;
  @override
  final String? avatar;
  @override
  @JsonKey(name: 'tg_username')
  final String? tgUsername;

  @override
  String toString() {
    return 'BasketUserDto(id: $id, phone: $phone, avatar: $avatar, tgUsername: $tgUsername)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BasketUserDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.avatar, avatar) || other.avatar == avatar) &&
            (identical(other.tgUsername, tgUsername) ||
                other.tgUsername == tgUsername));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, phone, avatar, tgUsername);

  /// Create a copy of BasketUserDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BasketUserDtoImplCopyWith<_$BasketUserDtoImpl> get copyWith =>
      __$$BasketUserDtoImplCopyWithImpl<_$BasketUserDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BasketUserDtoImplToJson(this);
  }
}

abstract class _BasketUserDto implements BasketUserDto {
  const factory _BasketUserDto({
    required final int id,
    final String? phone,
    final String? avatar,
    @JsonKey(name: 'tg_username') final String? tgUsername,
  }) = _$BasketUserDtoImpl;

  factory _BasketUserDto.fromJson(Map<String, dynamic> json) =
      _$BasketUserDtoImpl.fromJson;

  @override
  int get id;
  @override
  String? get phone;
  @override
  String? get avatar;
  @override
  @JsonKey(name: 'tg_username')
  String? get tgUsername;

  /// Create a copy of BasketUserDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BasketUserDtoImplCopyWith<_$BasketUserDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
