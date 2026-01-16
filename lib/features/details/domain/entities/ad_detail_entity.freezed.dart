// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ad_detail_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AdDetailEntity {
  int get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get price => throw _privateConstructorUsedError;
  int get categoryId => throw _privateConstructorUsedError;
  String? get categoryName => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  List<DetailImageEntity>? get images => throw _privateConstructorUsedError;
  ContactEntity? get contacts => throw _privateConstructorUsedError;

  /// Create a copy of AdDetailEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AdDetailEntityCopyWith<AdDetailEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdDetailEntityCopyWith<$Res> {
  factory $AdDetailEntityCopyWith(
    AdDetailEntity value,
    $Res Function(AdDetailEntity) then,
  ) = _$AdDetailEntityCopyWithImpl<$Res, AdDetailEntity>;
  @useResult
  $Res call({
    int id,
    String title,
    String description,
    String price,
    int categoryId,
    String? categoryName,
    String? location,
    String? createdAt,
    String? status,
    List<DetailImageEntity>? images,
    ContactEntity? contacts,
  });

  $ContactEntityCopyWith<$Res>? get contacts;
}

/// @nodoc
class _$AdDetailEntityCopyWithImpl<$Res, $Val extends AdDetailEntity>
    implements $AdDetailEntityCopyWith<$Res> {
  _$AdDetailEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AdDetailEntity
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
                      as List<DetailImageEntity>?,
            contacts: freezed == contacts
                ? _value.contacts
                : contacts // ignore: cast_nullable_to_non_nullable
                      as ContactEntity?,
          )
          as $Val,
    );
  }

  /// Create a copy of AdDetailEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ContactEntityCopyWith<$Res>? get contacts {
    if (_value.contacts == null) {
      return null;
    }

    return $ContactEntityCopyWith<$Res>(_value.contacts!, (value) {
      return _then(_value.copyWith(contacts: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AdDetailEntityImplCopyWith<$Res>
    implements $AdDetailEntityCopyWith<$Res> {
  factory _$$AdDetailEntityImplCopyWith(
    _$AdDetailEntityImpl value,
    $Res Function(_$AdDetailEntityImpl) then,
  ) = __$$AdDetailEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String title,
    String description,
    String price,
    int categoryId,
    String? categoryName,
    String? location,
    String? createdAt,
    String? status,
    List<DetailImageEntity>? images,
    ContactEntity? contacts,
  });

  @override
  $ContactEntityCopyWith<$Res>? get contacts;
}

/// @nodoc
class __$$AdDetailEntityImplCopyWithImpl<$Res>
    extends _$AdDetailEntityCopyWithImpl<$Res, _$AdDetailEntityImpl>
    implements _$$AdDetailEntityImplCopyWith<$Res> {
  __$$AdDetailEntityImplCopyWithImpl(
    _$AdDetailEntityImpl _value,
    $Res Function(_$AdDetailEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AdDetailEntity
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
      _$AdDetailEntityImpl(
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
                  as List<DetailImageEntity>?,
        contacts: freezed == contacts
            ? _value.contacts
            : contacts // ignore: cast_nullable_to_non_nullable
                  as ContactEntity?,
      ),
    );
  }
}

/// @nodoc

class _$AdDetailEntityImpl implements _AdDetailEntity {
  const _$AdDetailEntityImpl({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.categoryId,
    this.categoryName,
    this.location,
    this.createdAt,
    this.status,
    final List<DetailImageEntity>? images,
    this.contacts,
  }) : _images = images;

  @override
  final int id;
  @override
  final String title;
  @override
  final String description;
  @override
  final String price;
  @override
  final int categoryId;
  @override
  final String? categoryName;
  @override
  final String? location;
  @override
  final String? createdAt;
  @override
  final String? status;
  final List<DetailImageEntity>? _images;
  @override
  List<DetailImageEntity>? get images {
    final value = _images;
    if (value == null) return null;
    if (_images is EqualUnmodifiableListView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final ContactEntity? contacts;

  @override
  String toString() {
    return 'AdDetailEntity(id: $id, title: $title, description: $description, price: $price, categoryId: $categoryId, categoryName: $categoryName, location: $location, createdAt: $createdAt, status: $status, images: $images, contacts: $contacts)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdDetailEntityImpl &&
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

  /// Create a copy of AdDetailEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AdDetailEntityImplCopyWith<_$AdDetailEntityImpl> get copyWith =>
      __$$AdDetailEntityImplCopyWithImpl<_$AdDetailEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _AdDetailEntity implements AdDetailEntity {
  const factory _AdDetailEntity({
    required final int id,
    required final String title,
    required final String description,
    required final String price,
    required final int categoryId,
    final String? categoryName,
    final String? location,
    final String? createdAt,
    final String? status,
    final List<DetailImageEntity>? images,
    final ContactEntity? contacts,
  }) = _$AdDetailEntityImpl;

  @override
  int get id;
  @override
  String get title;
  @override
  String get description;
  @override
  String get price;
  @override
  int get categoryId;
  @override
  String? get categoryName;
  @override
  String? get location;
  @override
  String? get createdAt;
  @override
  String? get status;
  @override
  List<DetailImageEntity>? get images;
  @override
  ContactEntity? get contacts;

  /// Create a copy of AdDetailEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AdDetailEntityImplCopyWith<_$AdDetailEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DetailImageEntity {
  int get id => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  /// Create a copy of DetailImageEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DetailImageEntityCopyWith<DetailImageEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DetailImageEntityCopyWith<$Res> {
  factory $DetailImageEntityCopyWith(
    DetailImageEntity value,
    $Res Function(DetailImageEntity) then,
  ) = _$DetailImageEntityCopyWithImpl<$Res, DetailImageEntity>;
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class _$DetailImageEntityCopyWithImpl<$Res, $Val extends DetailImageEntity>
    implements $DetailImageEntityCopyWith<$Res> {
  _$DetailImageEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DetailImageEntity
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
abstract class _$$DetailImageEntityImplCopyWith<$Res>
    implements $DetailImageEntityCopyWith<$Res> {
  factory _$$DetailImageEntityImplCopyWith(
    _$DetailImageEntityImpl value,
    $Res Function(_$DetailImageEntityImpl) then,
  ) = __$$DetailImageEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String url});
}

/// @nodoc
class __$$DetailImageEntityImplCopyWithImpl<$Res>
    extends _$DetailImageEntityCopyWithImpl<$Res, _$DetailImageEntityImpl>
    implements _$$DetailImageEntityImplCopyWith<$Res> {
  __$$DetailImageEntityImplCopyWithImpl(
    _$DetailImageEntityImpl _value,
    $Res Function(_$DetailImageEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DetailImageEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? url = null}) {
    return _then(
      _$DetailImageEntityImpl(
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

class _$DetailImageEntityImpl implements _DetailImageEntity {
  const _$DetailImageEntityImpl({required this.id, required this.url});

  @override
  final int id;
  @override
  final String url;

  @override
  String toString() {
    return 'DetailImageEntity(id: $id, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DetailImageEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.url, url) || other.url == url));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, url);

  /// Create a copy of DetailImageEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DetailImageEntityImplCopyWith<_$DetailImageEntityImpl> get copyWith =>
      __$$DetailImageEntityImplCopyWithImpl<_$DetailImageEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _DetailImageEntity implements DetailImageEntity {
  const factory _DetailImageEntity({
    required final int id,
    required final String url,
  }) = _$DetailImageEntityImpl;

  @override
  int get id;
  @override
  String get url;

  /// Create a copy of DetailImageEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DetailImageEntityImplCopyWith<_$DetailImageEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ContactEntity {
  String? get userName => throw _privateConstructorUsedError;
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Create a copy of ContactEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ContactEntityCopyWith<ContactEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ContactEntityCopyWith<$Res> {
  factory $ContactEntityCopyWith(
    ContactEntity value,
    $Res Function(ContactEntity) then,
  ) = _$ContactEntityCopyWithImpl<$Res, ContactEntity>;
  @useResult
  $Res call({String? userName, String? updatedAt});
}

/// @nodoc
class _$ContactEntityCopyWithImpl<$Res, $Val extends ContactEntity>
    implements $ContactEntityCopyWith<$Res> {
  _$ContactEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ContactEntity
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
abstract class _$$ContactEntityImplCopyWith<$Res>
    implements $ContactEntityCopyWith<$Res> {
  factory _$$ContactEntityImplCopyWith(
    _$ContactEntityImpl value,
    $Res Function(_$ContactEntityImpl) then,
  ) = __$$ContactEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? userName, String? updatedAt});
}

/// @nodoc
class __$$ContactEntityImplCopyWithImpl<$Res>
    extends _$ContactEntityCopyWithImpl<$Res, _$ContactEntityImpl>
    implements _$$ContactEntityImplCopyWith<$Res> {
  __$$ContactEntityImplCopyWithImpl(
    _$ContactEntityImpl _value,
    $Res Function(_$ContactEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ContactEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? userName = freezed, Object? updatedAt = freezed}) {
    return _then(
      _$ContactEntityImpl(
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

class _$ContactEntityImpl implements _ContactEntity {
  const _$ContactEntityImpl({this.userName, this.updatedAt});

  @override
  final String? userName;
  @override
  final String? updatedAt;

  @override
  String toString() {
    return 'ContactEntity(userName: $userName, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ContactEntityImpl &&
            (identical(other.userName, userName) ||
                other.userName == userName) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, userName, updatedAt);

  /// Create a copy of ContactEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ContactEntityImplCopyWith<_$ContactEntityImpl> get copyWith =>
      __$$ContactEntityImplCopyWithImpl<_$ContactEntityImpl>(this, _$identity);
}

abstract class _ContactEntity implements ContactEntity {
  const factory _ContactEntity({
    final String? userName,
    final String? updatedAt,
  }) = _$ContactEntityImpl;

  @override
  String? get userName;
  @override
  String? get updatedAt;

  /// Create a copy of ContactEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ContactEntityImplCopyWith<_$ContactEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
