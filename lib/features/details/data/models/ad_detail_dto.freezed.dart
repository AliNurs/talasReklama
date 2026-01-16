// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ad_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AdDetailDto _$AdDetailDtoFromJson(Map<String, dynamic> json) {
  return _AdDetailDto.fromJson(json);
}

/// @nodoc
mixin _$AdDetailDto {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  @JsonKey(name: 'category')
  int get categoryId => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_name')
  String? get categoryName => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  List<DetailImageDto>? get images => throw _privateConstructorUsedError;
  ContactDto? get contacts => throw _privateConstructorUsedError;

  /// Serializes this AdDetailDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AdDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdDetailDtoCopyWith<AdDetailDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdDetailDtoCopyWith<$Res> {
  factory $AdDetailDtoCopyWith(
    AdDetailDto value,
    $Res Function(AdDetailDto) then,
  ) = _$AdDetailDtoCopyWithImpl<$Res, AdDetailDto>;
  @useResult
  $Res call({
    int id,
    String title,
    String description,
    String price,
    @JsonKey(name: 'category') int categoryId,
    @JsonKey(name: 'category_name') String? categoryName,
    String? location,
    @JsonKey(name: 'created_at') String? createdAt,
    String? status,
    List<DetailImageDto>? images,
    ContactDto? contacts,
  });

  $ContactDtoCopyWith<$Res>? get contacts;
}

/// @nodoc
class _$AdDetailDtoCopyWithImpl<$Res, $Val extends AdDetailDto>
    implements $AdDetailDtoCopyWith<$Res> {
  _$AdDetailDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? categoryId = null,
    Object? categoryName = freezed,
    Object? location = freezed,
    Object? createdAt = freezed,
    Object? status = freezed,
    Object? images = freezed,
    Object? contacts = freezed,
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
            categoryId: null == categoryId
                ? _value.categoryId
                : categoryId // ignore: cast_nullable_to_non_nullable
                      as int,
            categoryName: freezed == categoryName
                ? _value.categoryName
                : categoryName // ignore: cast_nullable_to_non_nullable
                      as String?,
            location: freezed == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String?,
            createdAt: freezed == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as String?,
            status: freezed == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String?,
            images: freezed == images
                ? _value.images
                : images // ignore: cast_nullable_to_non_nullable
                      as List<DetailImageDto>?,
            contacts: freezed == contacts
                ? _value.contacts
                : contacts // ignore: cast_nullable_to_non_nullable
                      as ContactDto?,
          )
          as $Val,
    );
  }

  /// Create a copy of AdDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContactDtoCopyWith<$Res>? get contacts {
    if (_value.contacts == null) {
      return null;
    }

    return $ContactDtoCopyWith<$Res>(_value.contacts!, (value) {
      return _then(_value.copyWith(contacts: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdDetailDtoImplCopyWith<$Res>
    implements $AdDetailDtoCopyWith<$Res> {
  factory _$$AdDetailDtoImplCopyWith(
    _$AdDetailDtoImpl value,
    $Res Function(_$AdDetailDtoImpl) then,
  ) = __$$AdDetailDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String description,
    String price,
    @JsonKey(name: 'category') int categoryId,
    @JsonKey(name: 'category_name') String? categoryName,
    String? location,
    @JsonKey(name: 'created_at') String? createdAt,
    String? status,
    List<DetailImageDto>? images,
    ContactDto? contacts,
  });

  @override
  $ContactDtoCopyWith<$Res>? get contacts;
}

/// @nodoc
class __$$AdDetailDtoImplCopyWithImpl<$Res>
    extends _$AdDetailDtoCopyWithImpl<$Res, _$AdDetailDtoImpl>
    implements _$$AdDetailDtoImplCopyWith<$Res> {
  __$$AdDetailDtoImplCopyWithImpl(
    _$AdDetailDtoImpl _value,
    $Res Function(_$AdDetailDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? price = null,
    Object? categoryId = null,
    Object? categoryName = freezed,
    Object? location = freezed,
    Object? createdAt = freezed,
    Object? status = freezed,
    Object? images = freezed,
    Object? contacts = freezed,
  }) {
    return _then(
      _$AdDetailDtoImpl(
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
        categoryId: null == categoryId
            ? _value.categoryId
            : categoryId // ignore: cast_nullable_to_non_nullable
                  as int,
        categoryName: freezed == categoryName
            ? _value.categoryName
            : categoryName // ignore: cast_nullable_to_non_nullable
                  as String?,
        location: freezed == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String?,
        createdAt: freezed == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as String?,
        status: freezed == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String?,
        images: freezed == images
            ? _value._images
            : images // ignore: cast_nullable_to_non_nullable
                  as List<DetailImageDto>?,
        contacts: freezed == contacts
            ? _value.contacts
            : contacts // ignore: cast_nullable_to_non_nullable
                  as ContactDto?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AdDetailDtoImpl extends _AdDetailDto {
  const _$AdDetailDtoImpl({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    @JsonKey(name: 'category') required this.categoryId,
    @JsonKey(name: 'category_name') this.categoryName,
    this.location,
    @JsonKey(name: 'created_at') this.createdAt,
    this.status,
    final List<DetailImageDto>? images,
    this.contacts,
  }) : _images = images,
       super._();

  factory _$AdDetailDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdDetailDtoImplFromJson(json);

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
  final int categoryId;
  @override
  @JsonKey(name: 'category_name')
  final String? categoryName;
  @override
  final String? location;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  final String? status;
  final List<DetailImageDto>? _images;
  @override
  List<DetailImageDto>? get images {
    final value = _images;
    if (value == null) return null;
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final ContactDto? contacts;

  @override
  String toString() {
    return 'AdDetailDto(id: $id, title: $title, description: $description, price: $price, categoryId: $categoryId, categoryName: $categoryName, location: $location, createdAt: $createdAt, status: $status, images: $images, contacts: $contacts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdDetailDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.categoryName, categoryName) ||
                other.categoryName == categoryName) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.contacts, contacts) ||
                other.contacts == contacts));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    description,
    price,
    categoryId,
    categoryName,
    location,
    createdAt,
    status,
    const DeepCollectionEquality().hash(_images),
    contacts,
  );

  /// Create a copy of AdDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdDetailDtoImplCopyWith<_$AdDetailDtoImpl> get copyWith =>
      __$$AdDetailDtoImplCopyWithImpl<_$AdDetailDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdDetailDtoImplToJson(this);
  }
}

abstract class _AdDetailDto extends AdDetailDto {
  const factory _AdDetailDto({
    required final int id,
    required final String title,
    required final String description,
    required final String price,
    @JsonKey(name: 'category') required final int categoryId,
    @JsonKey(name: 'category_name') final String? categoryName,
    final String? location,
    @JsonKey(name: 'created_at') final String? createdAt,
    final String? status,
    final List<DetailImageDto>? images,
    final ContactDto? contacts,
  }) = _$AdDetailDtoImpl;
  const _AdDetailDto._() : super._();

  factory _AdDetailDto.fromJson(Map<String, dynamic> json) =
      _$AdDetailDtoImpl.fromJson;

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
  int get categoryId;
  @override
  @JsonKey(name: 'category_name')
  String? get categoryName;
  @override
  String? get location;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  String? get status;
  @override
  List<DetailImageDto>? get images;
  @override
  ContactDto? get contacts;

  /// Create a copy of AdDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdDetailDtoImplCopyWith<_$AdDetailDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DetailImageDto _$DetailImageDtoFromJson(Map<String, dynamic> json) {
  return _DetailImageDto.fromJson(json);
}

/// @nodoc
mixin _$DetailImageDto {
  int get id => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  /// Serializes this DetailImageDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DetailImageDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DetailImageDtoCopyWith<DetailImageDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DetailImageDtoCopyWith<$Res> {
  factory $DetailImageDtoCopyWith(
    DetailImageDto value,
    $Res Function(DetailImageDto) then,
  ) = _$DetailImageDtoCopyWithImpl<$Res, DetailImageDto>;
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class _$DetailImageDtoCopyWithImpl<$Res, $Val extends DetailImageDto>
    implements $DetailImageDtoCopyWith<$Res> {
  _$DetailImageDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DetailImageDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? url = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DetailImageDtoImplCopyWith<$Res>
    implements $DetailImageDtoCopyWith<$Res> {
  factory _$$DetailImageDtoImplCopyWith(
    _$DetailImageDtoImpl value,
    $Res Function(_$DetailImageDtoImpl) then,
  ) = __$$DetailImageDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class __$$DetailImageDtoImplCopyWithImpl<$Res>
    extends _$DetailImageDtoCopyWithImpl<$Res, _$DetailImageDtoImpl>
    implements _$$DetailImageDtoImplCopyWith<$Res> {
  __$$DetailImageDtoImplCopyWithImpl(
    _$DetailImageDtoImpl _value,
    $Res Function(_$DetailImageDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DetailImageDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? url = null}) {
    return _then(
      _$DetailImageDtoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DetailImageDtoImpl extends _DetailImageDto {
  const _$DetailImageDtoImpl({required this.id, required this.url}) : super._();

  factory _$DetailImageDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$DetailImageDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String url;

  @override
  String toString() {
    return 'DetailImageDto(id: $id, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DetailImageDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, url);

  /// Create a copy of DetailImageDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DetailImageDtoImplCopyWith<_$DetailImageDtoImpl> get copyWith =>
      __$$DetailImageDtoImplCopyWithImpl<_$DetailImageDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DetailImageDtoImplToJson(this);
  }
}

abstract class _DetailImageDto extends DetailImageDto {
  const factory _DetailImageDto({
    required final int id,
    required final String url,
  }) = _$DetailImageDtoImpl;
  const _DetailImageDto._() : super._();

  factory _DetailImageDto.fromJson(Map<String, dynamic> json) =
      _$DetailImageDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get url;

  /// Create a copy of DetailImageDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DetailImageDtoImplCopyWith<_$DetailImageDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ContactDto _$ContactDtoFromJson(Map<String, dynamic> json) {
  return _ContactDto.fromJson(json);
}

/// @nodoc
mixin _$ContactDto {
  @JsonKey(name: 'user_name')
  String? get userName => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this ContactDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ContactDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContactDtoCopyWith<ContactDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContactDtoCopyWith<$Res> {
  factory $ContactDtoCopyWith(
    ContactDto value,
    $Res Function(ContactDto) then,
  ) = _$ContactDtoCopyWithImpl<$Res, ContactDto>;
  @useResult
  $Res call({
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'updated_at') String? updatedAt,
  });
}

/// @nodoc
class _$ContactDtoCopyWithImpl<$Res, $Val extends ContactDto>
    implements $ContactDtoCopyWith<$Res> {
  _$ContactDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContactDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userName = freezed, Object? updatedAt = freezed}) {
    return _then(
      _value.copyWith(
            userName: freezed == userName
                ? _value.userName
                : userName // ignore: cast_nullable_to_non_nullable
                      as String?,
            updatedAt: freezed == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ContactDtoImplCopyWith<$Res>
    implements $ContactDtoCopyWith<$Res> {
  factory _$$ContactDtoImplCopyWith(
    _$ContactDtoImpl value,
    $Res Function(_$ContactDtoImpl) then,
  ) = __$$ContactDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    @JsonKey(name: 'user_name') String? userName,
    @JsonKey(name: 'updated_at') String? updatedAt,
  });
}

/// @nodoc
class __$$ContactDtoImplCopyWithImpl<$Res>
    extends _$ContactDtoCopyWithImpl<$Res, _$ContactDtoImpl>
    implements _$$ContactDtoImplCopyWith<$Res> {
  __$$ContactDtoImplCopyWithImpl(
    _$ContactDtoImpl _value,
    $Res Function(_$ContactDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContactDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userName = freezed, Object? updatedAt = freezed}) {
    return _then(
      _$ContactDtoImpl(
        userName: freezed == userName
            ? _value.userName
            : userName // ignore: cast_nullable_to_non_nullable
                  as String?,
        updatedAt: freezed == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ContactDtoImpl extends _ContactDto {
  const _$ContactDtoImpl({
    @JsonKey(name: 'user_name') this.userName,
    @JsonKey(name: 'updated_at') this.updatedAt,
  }) : super._();

  factory _$ContactDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ContactDtoImplFromJson(json);

  @override
  @JsonKey(name: 'user_name')
  final String? userName;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @override
  String toString() {
    return 'ContactDto(userName: $userName, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContactDtoImpl &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, userName, updatedAt);

  /// Create a copy of ContactDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContactDtoImplCopyWith<_$ContactDtoImpl> get copyWith =>
      __$$ContactDtoImplCopyWithImpl<_$ContactDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ContactDtoImplToJson(this);
  }
}

abstract class _ContactDto extends ContactDto {
  const factory _ContactDto({
    @JsonKey(name: 'user_name') final String? userName,
    @JsonKey(name: 'updated_at') final String? updatedAt,
  }) = _$ContactDtoImpl;
  const _ContactDto._() : super._();

  factory _ContactDto.fromJson(Map<String, dynamic> json) =
      _$ContactDtoImpl.fromJson;

  @override
  @JsonKey(name: 'user_name')
  String? get userName;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt;

  /// Create a copy of ContactDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContactDtoImplCopyWith<_$ContactDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
