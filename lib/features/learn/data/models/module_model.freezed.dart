// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'module_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ModuleModel _$ModuleModelFromJson(Map<String, dynamic> json) {
  return _ModuleModel.fromJson(json);
}

/// @nodoc
mixin _$ModuleModel {
  int? get id => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  List<ModuleVideoModel> get videosList => throw _privateConstructorUsedError;
  List<ModuleStoryModel> get storiesList => throw _privateConstructorUsedError;

  /// Serializes this ModuleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ModuleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModuleModelCopyWith<ModuleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModuleModelCopyWith<$Res> {
  factory $ModuleModelCopyWith(
    ModuleModel value,
    $Res Function(ModuleModel) then,
  ) = _$ModuleModelCopyWithImpl<$Res, ModuleModel>;
  @useResult
  $Res call({
    int? id,
    String? title,
    List<ModuleVideoModel> videosList,
    List<ModuleStoryModel> storiesList,
  });
}

/// @nodoc
class _$ModuleModelCopyWithImpl<$Res, $Val extends ModuleModel>
    implements $ModuleModelCopyWith<$Res> {
  _$ModuleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModuleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? videosList = null,
    Object? storiesList = null,
  }) {
    return _then(
      _value.copyWith(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        videosList: null == videosList
            ? _value.videosList
            : videosList // ignore: cast_nullable_to_non_nullable
                  as List<ModuleVideoModel>,
        storiesList: null == storiesList
            ? _value.storiesList
            : storiesList // ignore: cast_nullable_to_non_nullable
                  as List<ModuleStoryModel>,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ModuleModelImplCopyWith<$Res>
    implements $ModuleModelCopyWith<$Res> {
  factory _$$ModuleModelImplCopyWith(
    _$ModuleModelImpl value,
    $Res Function(_$ModuleModelImpl) then,
  ) = __$$ModuleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? id,
    String? title,
    List<ModuleVideoModel> videosList,
    List<ModuleStoryModel> storiesList,
  });
}

/// @nodoc
class __$$ModuleModelImplCopyWithImpl<$Res>
    extends _$ModuleModelCopyWithImpl<$Res, _$ModuleModelImpl>
    implements _$$ModuleModelImplCopyWith<$Res> {
  __$$ModuleModelImplCopyWithImpl(
    _$ModuleModelImpl _value,
    $Res Function(_$ModuleModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ModuleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? videosList = null,
    Object? storiesList = null,
  }) {
    return _then(
      _$ModuleModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        videosList: null == videosList
            ? _value._videosList
            : videosList // ignore: cast_nullable_to_non_nullable
                  as List<ModuleVideoModel>,
        storiesList: null == storiesList
            ? _value._storiesList
            : storiesList // ignore: cast_nullable_to_non_nullable
                  as List<ModuleStoryModel>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ModuleModelImpl extends _ModuleModel {
  const _$ModuleModelImpl({
    this.id,
    this.title,
    List<ModuleVideoModel> videosList = const [],
    List<ModuleStoryModel> storiesList = const [],
  }) : _videosList = videosList,
       _storiesList = storiesList,
       super._();

  factory _$ModuleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ModuleModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String? title;
  final List<ModuleVideoModel> _videosList;
  @override
  @JsonKey()
  List<ModuleVideoModel> get videosList {
    if (_videosList is EqualUnmodifiableListView) return _videosList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_videosList);
  }

  final List<ModuleStoryModel> _storiesList;
  @override
  @JsonKey()
  List<ModuleStoryModel> get storiesList {
    if (_storiesList is EqualUnmodifiableListView) return _storiesList;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_storiesList);
  }

  @override
  String toString() {
    return 'ModuleModel(id: $id, title: $title, videosList: $videosList, storiesList: $storiesList)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModuleModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            const DeepCollectionEquality().equals(
              other._videosList,
              _videosList,
            ) &&
            const DeepCollectionEquality().equals(
              other._storiesList,
              _storiesList,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    const DeepCollectionEquality().hash(_videosList),
    const DeepCollectionEquality().hash(_storiesList),
  );

  /// Create a copy of ModuleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModuleModelImplCopyWith<_$ModuleModelImpl> get copyWith =>
      __$$ModuleModelImplCopyWithImpl<_$ModuleModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ModuleModelImplToJson(this);
  }
}

abstract class _ModuleModel extends ModuleModel {
  const factory _ModuleModel({
    int? id,
    String? title,
    List<ModuleVideoModel> videosList,
    List<ModuleStoryModel> storiesList,
  }) = _$ModuleModelImpl;
  const _ModuleModel._() : super._();

  factory _ModuleModel.fromJson(Map<String, dynamic> json) =
      _$ModuleModelImpl.fromJson;

  @override
  int? get id;
  @override
  String? get title;
  @override
  List<ModuleVideoModel> get videosList;
  @override
  List<ModuleStoryModel> get storiesList;

  /// Create a copy of ModuleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModuleModelImplCopyWith<_$ModuleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ModuleVideoModel _$ModuleVideoModelFromJson(Map<String, dynamic> json) {
  return _ModuleVideoModel.fromJson(json);
}

/// @nodoc
mixin _$ModuleVideoModel {
  int? get id => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get videoDuration => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  String? get avatarUrl => throw _privateConstructorUsedError;

  /// Serializes this ModuleVideoModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ModuleVideoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModuleVideoModelCopyWith<ModuleVideoModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModuleVideoModelCopyWith<$Res> {
  factory $ModuleVideoModelCopyWith(
    ModuleVideoModel value,
    $Res Function(ModuleVideoModel) then,
  ) = _$ModuleVideoModelCopyWithImpl<$Res, ModuleVideoModel>;
  @useResult
  $Res call({
    int? id,
    String? title,
    String? videoDuration,
    String? image,
    String? avatarUrl,
  });
}

/// @nodoc
class _$ModuleVideoModelCopyWithImpl<$Res, $Val extends ModuleVideoModel>
    implements $ModuleVideoModelCopyWith<$Res> {
  _$ModuleVideoModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModuleVideoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? videoDuration = freezed,
    Object? image = freezed,
    Object? avatarUrl = freezed,
  }) {
    return _then(
      _value.copyWith(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        videoDuration: freezed == videoDuration
            ? _value.videoDuration
            : videoDuration // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        avatarUrl: freezed == avatarUrl
            ? _value.avatarUrl
            : avatarUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ModuleVideoModelImplCopyWith<$Res>
    implements $ModuleVideoModelCopyWith<$Res> {
  factory _$$ModuleVideoModelImplCopyWith(
    _$ModuleVideoModelImpl value,
    $Res Function(_$ModuleVideoModelImpl) then,
  ) = __$$ModuleVideoModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? id,
    String? title,
    String? videoDuration,
    String? image,
    String? avatarUrl,
  });
}

/// @nodoc
class __$$ModuleVideoModelImplCopyWithImpl<$Res>
    extends _$ModuleVideoModelCopyWithImpl<$Res, _$ModuleVideoModelImpl>
    implements _$$ModuleVideoModelImplCopyWith<$Res> {
  __$$ModuleVideoModelImplCopyWithImpl(
    _$ModuleVideoModelImpl _value,
    $Res Function(_$ModuleVideoModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ModuleVideoModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? videoDuration = freezed,
    Object? image = freezed,
    Object? avatarUrl = freezed,
  }) {
    return _then(
      _$ModuleVideoModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        title: freezed == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String?,
        videoDuration: freezed == videoDuration
            ? _value.videoDuration
            : videoDuration // ignore: cast_nullable_to_non_nullable
                  as String?,
        image: freezed == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String?,
        avatarUrl: freezed == avatarUrl
            ? _value.avatarUrl
            : avatarUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ModuleVideoModelImpl extends _ModuleVideoModel {
  const _$ModuleVideoModelImpl({
    this.id,
    this.title,
    this.videoDuration,
    this.image,
    this.avatarUrl,
  }) : super._();

  factory _$ModuleVideoModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ModuleVideoModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String? title;
  @override
  final String? videoDuration;
  @override
  final String? image;
  @override
  final String? avatarUrl;

  @override
  String toString() {
    return 'ModuleVideoModel(id: $id, title: $title, videoDuration: $videoDuration, image: $image, avatarUrl: $avatarUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModuleVideoModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.videoDuration, videoDuration) ||
                other.videoDuration == videoDuration) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, title, videoDuration, image, avatarUrl);

  /// Create a copy of ModuleVideoModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModuleVideoModelImplCopyWith<_$ModuleVideoModelImpl> get copyWith =>
      __$$ModuleVideoModelImplCopyWithImpl<_$ModuleVideoModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ModuleVideoModelImplToJson(this);
  }
}

abstract class _ModuleVideoModel extends ModuleVideoModel {
  const factory _ModuleVideoModel({
    int? id,
    String? title,
    String? videoDuration,
    String? image,
    String? avatarUrl,
  }) = _$ModuleVideoModelImpl;
  const _ModuleVideoModel._() : super._();

  factory _ModuleVideoModel.fromJson(Map<String, dynamic> json) =
      _$ModuleVideoModelImpl.fromJson;

  @override
  int? get id;
  @override
  String? get title;
  @override
  String? get videoDuration;
  @override
  String? get image;
  @override
  String? get avatarUrl;

  /// Create a copy of ModuleVideoModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModuleVideoModelImplCopyWith<_$ModuleVideoModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ModuleStoryModel _$ModuleStoryModelFromJson(Map<String, dynamic> json) {
  return _ModuleStoryModel.fromJson(json);
}

/// @nodoc
mixin _$ModuleStoryModel {
  int? get id => throw _privateConstructorUsedError;
  String? get text => throw _privateConstructorUsedError;
  String? get thumbal => throw _privateConstructorUsedError;
  List<String> get imagesUrl => throw _privateConstructorUsedError;

  /// Serializes this ModuleStoryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ModuleStoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModuleStoryModelCopyWith<ModuleStoryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModuleStoryModelCopyWith<$Res> {
  factory $ModuleStoryModelCopyWith(
    ModuleStoryModel value,
    $Res Function(ModuleStoryModel) then,
  ) = _$ModuleStoryModelCopyWithImpl<$Res, ModuleStoryModel>;
  @useResult
  $Res call({int? id, String? text, String? thumbal, List<String> imagesUrl});
}

/// @nodoc
class _$ModuleStoryModelCopyWithImpl<$Res, $Val extends ModuleStoryModel>
    implements $ModuleStoryModelCopyWith<$Res> {
  _$ModuleStoryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModuleStoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = freezed,
    Object? thumbal = freezed,
    Object? imagesUrl = null,
  }) {
    return _then(
      _value.copyWith(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        text: freezed == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbal: freezed == thumbal
            ? _value.thumbal
            : thumbal // ignore: cast_nullable_to_non_nullable
                  as String?,
        imagesUrl: null == imagesUrl
            ? _value.imagesUrl
            : imagesUrl // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ModuleStoryModelImplCopyWith<$Res>
    implements $ModuleStoryModelCopyWith<$Res> {
  factory _$$ModuleStoryModelImplCopyWith(
    _$ModuleStoryModelImpl value,
    $Res Function(_$ModuleStoryModelImpl) then,
  ) = __$$ModuleStoryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? id, String? text, String? thumbal, List<String> imagesUrl});
}

/// @nodoc
class __$$ModuleStoryModelImplCopyWithImpl<$Res>
    extends _$ModuleStoryModelCopyWithImpl<$Res, _$ModuleStoryModelImpl>
    implements _$$ModuleStoryModelImplCopyWith<$Res> {
  __$$ModuleStoryModelImplCopyWithImpl(
    _$ModuleStoryModelImpl _value,
    $Res Function(_$ModuleStoryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ModuleStoryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = freezed,
    Object? thumbal = freezed,
    Object? imagesUrl = null,
  }) {
    return _then(
      _$ModuleStoryModelImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        text: freezed == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        thumbal: freezed == thumbal
            ? _value.thumbal
            : thumbal // ignore: cast_nullable_to_non_nullable
                  as String?,
        imagesUrl: null == imagesUrl
            ? _value._imagesUrl
            : imagesUrl // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ModuleStoryModelImpl extends _ModuleStoryModel {
  const _$ModuleStoryModelImpl({
    this.id,
    this.text,
    this.thumbal,
    List<String> imagesUrl = const [],
  }) : _imagesUrl = imagesUrl,
       super._();

  factory _$ModuleStoryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ModuleStoryModelImplFromJson(json);

  @override
  final int? id;
  @override
  final String? text;
  @override
  final String? thumbal;
  final List<String> _imagesUrl;
  @override
  @JsonKey()
  List<String> get imagesUrl {
    if (_imagesUrl is EqualUnmodifiableListView) return _imagesUrl;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_imagesUrl);
  }

  @override
  String toString() {
    return 'ModuleStoryModel(id: $id, text: $text, thumbal: $thumbal, imagesUrl: $imagesUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModuleStoryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.thumbal, thumbal) || other.thumbal == thumbal) &&
            const DeepCollectionEquality().equals(
              other._imagesUrl,
              _imagesUrl,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    text,
    thumbal,
    const DeepCollectionEquality().hash(_imagesUrl),
  );

  /// Create a copy of ModuleStoryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModuleStoryModelImplCopyWith<_$ModuleStoryModelImpl> get copyWith =>
      __$$ModuleStoryModelImplCopyWithImpl<_$ModuleStoryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ModuleStoryModelImplToJson(this);
  }
}

abstract class _ModuleStoryModel extends ModuleStoryModel {
  const factory _ModuleStoryModel({
    int? id,
    String? text,
    String? thumbal,
    List<String> imagesUrl,
  }) = _$ModuleStoryModelImpl;
  const _ModuleStoryModel._() : super._();

  factory _ModuleStoryModel.fromJson(Map<String, dynamic> json) =
      _$ModuleStoryModelImpl.fromJson;

  @override
  int? get id;
  @override
  String? get text;
  @override
  String? get thumbal;
  @override
  List<String> get imagesUrl;

  /// Create a copy of ModuleStoryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModuleStoryModelImplCopyWith<_$ModuleStoryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
