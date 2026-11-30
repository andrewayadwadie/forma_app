// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_photo_progress_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AddPhotoProgressEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(DateTime date) selectDate,
    required TResult Function(File image) selectImage,
    required TResult Function(String weight) addWeight,
    required TResult Function(int index) selectImageIndex,
    required TResult Function() saveToProgress,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(DateTime date)? selectDate,
    TResult? Function(File image)? selectImage,
    TResult? Function(String weight)? addWeight,
    TResult? Function(int index)? selectImageIndex,
    TResult? Function()? saveToProgress,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(DateTime date)? selectDate,
    TResult Function(File image)? selectImage,
    TResult Function(String weight)? addWeight,
    TResult Function(int index)? selectImageIndex,
    TResult Function()? saveToProgress,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SelectDate value) selectDate,
    required TResult Function(_SelectImage value) selectImage,
    required TResult Function(_AddWeight value) addWeight,
    required TResult Function(_SelectImageIndex value) selectImageIndex,
    required TResult Function(_SaveToProgress value) saveToProgress,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SelectDate value)? selectDate,
    TResult? Function(_SelectImage value)? selectImage,
    TResult? Function(_AddWeight value)? addWeight,
    TResult? Function(_SelectImageIndex value)? selectImageIndex,
    TResult? Function(_SaveToProgress value)? saveToProgress,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SelectDate value)? selectDate,
    TResult Function(_SelectImage value)? selectImage,
    TResult Function(_AddWeight value)? addWeight,
    TResult Function(_SelectImageIndex value)? selectImageIndex,
    TResult Function(_SaveToProgress value)? saveToProgress,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddPhotoProgressEventCopyWith<$Res> {
  factory $AddPhotoProgressEventCopyWith(
    AddPhotoProgressEvent value,
    $Res Function(AddPhotoProgressEvent) then,
  ) = _$AddPhotoProgressEventCopyWithImpl<$Res, AddPhotoProgressEvent>;
}

/// @nodoc
class _$AddPhotoProgressEventCopyWithImpl<
  $Res,
  $Val extends AddPhotoProgressEvent
>
    implements $AddPhotoProgressEventCopyWith<$Res> {
  _$AddPhotoProgressEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
    _$StartedImpl value,
    $Res Function(_$StartedImpl) then,
  ) = __$$StartedImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$AddPhotoProgressEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'AddPhotoProgressEvent.started()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$StartedImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(DateTime date) selectDate,
    required TResult Function(File image) selectImage,
    required TResult Function(String weight) addWeight,
    required TResult Function(int index) selectImageIndex,
    required TResult Function() saveToProgress,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(DateTime date)? selectDate,
    TResult? Function(File image)? selectImage,
    TResult? Function(String weight)? addWeight,
    TResult? Function(int index)? selectImageIndex,
    TResult? Function()? saveToProgress,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(DateTime date)? selectDate,
    TResult Function(File image)? selectImage,
    TResult Function(String weight)? addWeight,
    TResult Function(int index)? selectImageIndex,
    TResult Function()? saveToProgress,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SelectDate value) selectDate,
    required TResult Function(_SelectImage value) selectImage,
    required TResult Function(_AddWeight value) addWeight,
    required TResult Function(_SelectImageIndex value) selectImageIndex,
    required TResult Function(_SaveToProgress value) saveToProgress,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SelectDate value)? selectDate,
    TResult? Function(_SelectImage value)? selectImage,
    TResult? Function(_AddWeight value)? addWeight,
    TResult? Function(_SelectImageIndex value)? selectImageIndex,
    TResult? Function(_SaveToProgress value)? saveToProgress,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SelectDate value)? selectDate,
    TResult Function(_SelectImage value)? selectImage,
    TResult Function(_AddWeight value)? addWeight,
    TResult Function(_SelectImageIndex value)? selectImageIndex,
    TResult Function(_SaveToProgress value)? saveToProgress,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements AddPhotoProgressEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$SelectDateImplCopyWith<$Res> {
  factory _$$SelectDateImplCopyWith(
    _$SelectDateImpl value,
    $Res Function(_$SelectDateImpl) then,
  ) = __$$SelectDateImplCopyWithImpl<$Res>;
  @useResult
  $Res call({DateTime date});
}

/// @nodoc
class __$$SelectDateImplCopyWithImpl<$Res>
    extends _$AddPhotoProgressEventCopyWithImpl<$Res, _$SelectDateImpl>
    implements _$$SelectDateImplCopyWith<$Res> {
  __$$SelectDateImplCopyWithImpl(
    _$SelectDateImpl _value,
    $Res Function(_$SelectDateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? date = null}) {
    return _then(
      _$SelectDateImpl(
        null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$SelectDateImpl implements _SelectDate {
  const _$SelectDateImpl(this.date);

  @override
  final DateTime date;

  @override
  String toString() {
    return 'AddPhotoProgressEvent.selectDate(date: $date)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectDateImpl &&
            (identical(other.date, date) || other.date == date));
  }

  @override
  int get hashCode => Object.hash(runtimeType, date);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectDateImplCopyWith<_$SelectDateImpl> get copyWith =>
      __$$SelectDateImplCopyWithImpl<_$SelectDateImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(DateTime date) selectDate,
    required TResult Function(File image) selectImage,
    required TResult Function(String weight) addWeight,
    required TResult Function(int index) selectImageIndex,
    required TResult Function() saveToProgress,
  }) {
    return selectDate(date);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(DateTime date)? selectDate,
    TResult? Function(File image)? selectImage,
    TResult? Function(String weight)? addWeight,
    TResult? Function(int index)? selectImageIndex,
    TResult? Function()? saveToProgress,
  }) {
    return selectDate?.call(date);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(DateTime date)? selectDate,
    TResult Function(File image)? selectImage,
    TResult Function(String weight)? addWeight,
    TResult Function(int index)? selectImageIndex,
    TResult Function()? saveToProgress,
    required TResult orElse(),
  }) {
    if (selectDate != null) {
      return selectDate(date);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SelectDate value) selectDate,
    required TResult Function(_SelectImage value) selectImage,
    required TResult Function(_AddWeight value) addWeight,
    required TResult Function(_SelectImageIndex value) selectImageIndex,
    required TResult Function(_SaveToProgress value) saveToProgress,
  }) {
    return selectDate(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SelectDate value)? selectDate,
    TResult? Function(_SelectImage value)? selectImage,
    TResult? Function(_AddWeight value)? addWeight,
    TResult? Function(_SelectImageIndex value)? selectImageIndex,
    TResult? Function(_SaveToProgress value)? saveToProgress,
  }) {
    return selectDate?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SelectDate value)? selectDate,
    TResult Function(_SelectImage value)? selectImage,
    TResult Function(_AddWeight value)? addWeight,
    TResult Function(_SelectImageIndex value)? selectImageIndex,
    TResult Function(_SaveToProgress value)? saveToProgress,
    required TResult orElse(),
  }) {
    if (selectDate != null) {
      return selectDate(this);
    }
    return orElse();
  }
}

abstract class _SelectDate implements AddPhotoProgressEvent {
  const factory _SelectDate(DateTime date) = _$SelectDateImpl;

  DateTime get date;

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectDateImplCopyWith<_$SelectDateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectImageImplCopyWith<$Res> {
  factory _$$SelectImageImplCopyWith(
    _$SelectImageImpl value,
    $Res Function(_$SelectImageImpl) then,
  ) = __$$SelectImageImplCopyWithImpl<$Res>;
  @useResult
  $Res call({File image});
}

/// @nodoc
class __$$SelectImageImplCopyWithImpl<$Res>
    extends _$AddPhotoProgressEventCopyWithImpl<$Res, _$SelectImageImpl>
    implements _$$SelectImageImplCopyWith<$Res> {
  __$$SelectImageImplCopyWithImpl(
    _$SelectImageImpl _value,
    $Res Function(_$SelectImageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? image = null}) {
    return _then(
      _$SelectImageImpl(
        null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as File,
      ),
    );
  }
}

/// @nodoc

class _$SelectImageImpl implements _SelectImage {
  const _$SelectImageImpl(this.image);

  @override
  final File image;

  @override
  String toString() {
    return 'AddPhotoProgressEvent.selectImage(image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectImageImpl &&
            (identical(other.image, image) || other.image == image));
  }

  @override
  int get hashCode => Object.hash(runtimeType, image);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectImageImplCopyWith<_$SelectImageImpl> get copyWith =>
      __$$SelectImageImplCopyWithImpl<_$SelectImageImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(DateTime date) selectDate,
    required TResult Function(File image) selectImage,
    required TResult Function(String weight) addWeight,
    required TResult Function(int index) selectImageIndex,
    required TResult Function() saveToProgress,
  }) {
    return selectImage(image);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(DateTime date)? selectDate,
    TResult? Function(File image)? selectImage,
    TResult? Function(String weight)? addWeight,
    TResult? Function(int index)? selectImageIndex,
    TResult? Function()? saveToProgress,
  }) {
    return selectImage?.call(image);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(DateTime date)? selectDate,
    TResult Function(File image)? selectImage,
    TResult Function(String weight)? addWeight,
    TResult Function(int index)? selectImageIndex,
    TResult Function()? saveToProgress,
    required TResult orElse(),
  }) {
    if (selectImage != null) {
      return selectImage(image);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SelectDate value) selectDate,
    required TResult Function(_SelectImage value) selectImage,
    required TResult Function(_AddWeight value) addWeight,
    required TResult Function(_SelectImageIndex value) selectImageIndex,
    required TResult Function(_SaveToProgress value) saveToProgress,
  }) {
    return selectImage(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SelectDate value)? selectDate,
    TResult? Function(_SelectImage value)? selectImage,
    TResult? Function(_AddWeight value)? addWeight,
    TResult? Function(_SelectImageIndex value)? selectImageIndex,
    TResult? Function(_SaveToProgress value)? saveToProgress,
  }) {
    return selectImage?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SelectDate value)? selectDate,
    TResult Function(_SelectImage value)? selectImage,
    TResult Function(_AddWeight value)? addWeight,
    TResult Function(_SelectImageIndex value)? selectImageIndex,
    TResult Function(_SaveToProgress value)? saveToProgress,
    required TResult orElse(),
  }) {
    if (selectImage != null) {
      return selectImage(this);
    }
    return orElse();
  }
}

abstract class _SelectImage implements AddPhotoProgressEvent {
  const factory _SelectImage(File image) = _$SelectImageImpl;

  File get image;

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectImageImplCopyWith<_$SelectImageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$AddWeightImplCopyWith<$Res> {
  factory _$$AddWeightImplCopyWith(
    _$AddWeightImpl value,
    $Res Function(_$AddWeightImpl) then,
  ) = __$$AddWeightImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String weight});
}

/// @nodoc
class __$$AddWeightImplCopyWithImpl<$Res>
    extends _$AddPhotoProgressEventCopyWithImpl<$Res, _$AddWeightImpl>
    implements _$$AddWeightImplCopyWith<$Res> {
  __$$AddWeightImplCopyWithImpl(
    _$AddWeightImpl _value,
    $Res Function(_$AddWeightImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? weight = null}) {
    return _then(
      _$AddWeightImpl(
        null == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$AddWeightImpl implements _AddWeight {
  const _$AddWeightImpl(this.weight);

  @override
  final String weight;

  @override
  String toString() {
    return 'AddPhotoProgressEvent.addWeight(weight: $weight)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddWeightImpl &&
            (identical(other.weight, weight) || other.weight == weight));
  }

  @override
  int get hashCode => Object.hash(runtimeType, weight);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddWeightImplCopyWith<_$AddWeightImpl> get copyWith =>
      __$$AddWeightImplCopyWithImpl<_$AddWeightImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(DateTime date) selectDate,
    required TResult Function(File image) selectImage,
    required TResult Function(String weight) addWeight,
    required TResult Function(int index) selectImageIndex,
    required TResult Function() saveToProgress,
  }) {
    return addWeight(weight);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(DateTime date)? selectDate,
    TResult? Function(File image)? selectImage,
    TResult? Function(String weight)? addWeight,
    TResult? Function(int index)? selectImageIndex,
    TResult? Function()? saveToProgress,
  }) {
    return addWeight?.call(weight);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(DateTime date)? selectDate,
    TResult Function(File image)? selectImage,
    TResult Function(String weight)? addWeight,
    TResult Function(int index)? selectImageIndex,
    TResult Function()? saveToProgress,
    required TResult orElse(),
  }) {
    if (addWeight != null) {
      return addWeight(weight);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SelectDate value) selectDate,
    required TResult Function(_SelectImage value) selectImage,
    required TResult Function(_AddWeight value) addWeight,
    required TResult Function(_SelectImageIndex value) selectImageIndex,
    required TResult Function(_SaveToProgress value) saveToProgress,
  }) {
    return addWeight(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SelectDate value)? selectDate,
    TResult? Function(_SelectImage value)? selectImage,
    TResult? Function(_AddWeight value)? addWeight,
    TResult? Function(_SelectImageIndex value)? selectImageIndex,
    TResult? Function(_SaveToProgress value)? saveToProgress,
  }) {
    return addWeight?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SelectDate value)? selectDate,
    TResult Function(_SelectImage value)? selectImage,
    TResult Function(_AddWeight value)? addWeight,
    TResult Function(_SelectImageIndex value)? selectImageIndex,
    TResult Function(_SaveToProgress value)? saveToProgress,
    required TResult orElse(),
  }) {
    if (addWeight != null) {
      return addWeight(this);
    }
    return orElse();
  }
}

abstract class _AddWeight implements AddPhotoProgressEvent {
  const factory _AddWeight(String weight) = _$AddWeightImpl;

  String get weight;

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddWeightImplCopyWith<_$AddWeightImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SelectImageIndexImplCopyWith<$Res> {
  factory _$$SelectImageIndexImplCopyWith(
    _$SelectImageIndexImpl value,
    $Res Function(_$SelectImageIndexImpl) then,
  ) = __$$SelectImageIndexImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int index});
}

/// @nodoc
class __$$SelectImageIndexImplCopyWithImpl<$Res>
    extends _$AddPhotoProgressEventCopyWithImpl<$Res, _$SelectImageIndexImpl>
    implements _$$SelectImageIndexImplCopyWith<$Res> {
  __$$SelectImageIndexImplCopyWithImpl(
    _$SelectImageIndexImpl _value,
    $Res Function(_$SelectImageIndexImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? index = null}) {
    return _then(
      _$SelectImageIndexImpl(
        null == index
            ? _value.index
            : index // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$SelectImageIndexImpl implements _SelectImageIndex {
  const _$SelectImageIndexImpl(this.index);

  @override
  final int index;

  @override
  String toString() {
    return 'AddPhotoProgressEvent.selectImageIndex(index: $index)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SelectImageIndexImpl &&
            (identical(other.index, index) || other.index == index));
  }

  @override
  int get hashCode => Object.hash(runtimeType, index);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SelectImageIndexImplCopyWith<_$SelectImageIndexImpl> get copyWith =>
      __$$SelectImageIndexImplCopyWithImpl<_$SelectImageIndexImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(DateTime date) selectDate,
    required TResult Function(File image) selectImage,
    required TResult Function(String weight) addWeight,
    required TResult Function(int index) selectImageIndex,
    required TResult Function() saveToProgress,
  }) {
    return selectImageIndex(index);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(DateTime date)? selectDate,
    TResult? Function(File image)? selectImage,
    TResult? Function(String weight)? addWeight,
    TResult? Function(int index)? selectImageIndex,
    TResult? Function()? saveToProgress,
  }) {
    return selectImageIndex?.call(index);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(DateTime date)? selectDate,
    TResult Function(File image)? selectImage,
    TResult Function(String weight)? addWeight,
    TResult Function(int index)? selectImageIndex,
    TResult Function()? saveToProgress,
    required TResult orElse(),
  }) {
    if (selectImageIndex != null) {
      return selectImageIndex(index);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SelectDate value) selectDate,
    required TResult Function(_SelectImage value) selectImage,
    required TResult Function(_AddWeight value) addWeight,
    required TResult Function(_SelectImageIndex value) selectImageIndex,
    required TResult Function(_SaveToProgress value) saveToProgress,
  }) {
    return selectImageIndex(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SelectDate value)? selectDate,
    TResult? Function(_SelectImage value)? selectImage,
    TResult? Function(_AddWeight value)? addWeight,
    TResult? Function(_SelectImageIndex value)? selectImageIndex,
    TResult? Function(_SaveToProgress value)? saveToProgress,
  }) {
    return selectImageIndex?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SelectDate value)? selectDate,
    TResult Function(_SelectImage value)? selectImage,
    TResult Function(_AddWeight value)? addWeight,
    TResult Function(_SelectImageIndex value)? selectImageIndex,
    TResult Function(_SaveToProgress value)? saveToProgress,
    required TResult orElse(),
  }) {
    if (selectImageIndex != null) {
      return selectImageIndex(this);
    }
    return orElse();
  }
}

abstract class _SelectImageIndex implements AddPhotoProgressEvent {
  const factory _SelectImageIndex(int index) = _$SelectImageIndexImpl;

  int get index;

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SelectImageIndexImplCopyWith<_$SelectImageIndexImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SaveToProgressImplCopyWith<$Res> {
  factory _$$SaveToProgressImplCopyWith(
    _$SaveToProgressImpl value,
    $Res Function(_$SaveToProgressImpl) then,
  ) = __$$SaveToProgressImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SaveToProgressImplCopyWithImpl<$Res>
    extends _$AddPhotoProgressEventCopyWithImpl<$Res, _$SaveToProgressImpl>
    implements _$$SaveToProgressImplCopyWith<$Res> {
  __$$SaveToProgressImplCopyWithImpl(
    _$SaveToProgressImpl _value,
    $Res Function(_$SaveToProgressImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddPhotoProgressEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SaveToProgressImpl implements _SaveToProgress {
  const _$SaveToProgressImpl();

  @override
  String toString() {
    return 'AddPhotoProgressEvent.saveToProgress()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SaveToProgressImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function(DateTime date) selectDate,
    required TResult Function(File image) selectImage,
    required TResult Function(String weight) addWeight,
    required TResult Function(int index) selectImageIndex,
    required TResult Function() saveToProgress,
  }) {
    return saveToProgress();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function(DateTime date)? selectDate,
    TResult? Function(File image)? selectImage,
    TResult? Function(String weight)? addWeight,
    TResult? Function(int index)? selectImageIndex,
    TResult? Function()? saveToProgress,
  }) {
    return saveToProgress?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function(DateTime date)? selectDate,
    TResult Function(File image)? selectImage,
    TResult Function(String weight)? addWeight,
    TResult Function(int index)? selectImageIndex,
    TResult Function()? saveToProgress,
    required TResult orElse(),
  }) {
    if (saveToProgress != null) {
      return saveToProgress();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_SelectDate value) selectDate,
    required TResult Function(_SelectImage value) selectImage,
    required TResult Function(_AddWeight value) addWeight,
    required TResult Function(_SelectImageIndex value) selectImageIndex,
    required TResult Function(_SaveToProgress value) saveToProgress,
  }) {
    return saveToProgress(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_SelectDate value)? selectDate,
    TResult? Function(_SelectImage value)? selectImage,
    TResult? Function(_AddWeight value)? addWeight,
    TResult? Function(_SelectImageIndex value)? selectImageIndex,
    TResult? Function(_SaveToProgress value)? saveToProgress,
  }) {
    return saveToProgress?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_SelectDate value)? selectDate,
    TResult Function(_SelectImage value)? selectImage,
    TResult Function(_AddWeight value)? addWeight,
    TResult Function(_SelectImageIndex value)? selectImageIndex,
    TResult Function(_SaveToProgress value)? saveToProgress,
    required TResult orElse(),
  }) {
    if (saveToProgress != null) {
      return saveToProgress(this);
    }
    return orElse();
  }
}

abstract class _SaveToProgress implements AddPhotoProgressEvent {
  const factory _SaveToProgress() = _$SaveToProgressImpl;
}

/// @nodoc
mixin _$AddPhotoProgressState {
  RequestState get requestState => throw _privateConstructorUsedError;
  Map<String, File?> get images => throw _privateConstructorUsedError;
  double? get weight => throw _privateConstructorUsedError;
  DateTime? get date => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;
  int get activeImageIndex => throw _privateConstructorUsedError;

  /// Create a copy of AddPhotoProgressState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AddPhotoProgressStateCopyWith<AddPhotoProgressState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AddPhotoProgressStateCopyWith<$Res> {
  factory $AddPhotoProgressStateCopyWith(
    AddPhotoProgressState value,
    $Res Function(AddPhotoProgressState) then,
  ) = _$AddPhotoProgressStateCopyWithImpl<$Res, AddPhotoProgressState>;
  @useResult
  $Res call({
    RequestState requestState,
    Map<String, File?> images,
    double? weight,
    DateTime? date,
    String? errorMsg,
    int activeImageIndex,
  });
}

/// @nodoc
class _$AddPhotoProgressStateCopyWithImpl<
  $Res,
  $Val extends AddPhotoProgressState
>
    implements $AddPhotoProgressStateCopyWith<$Res> {
  _$AddPhotoProgressStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AddPhotoProgressState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? images = null,
    Object? weight = freezed,
    Object? date = freezed,
    Object? errorMsg = freezed,
    Object? activeImageIndex = null,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        images: null == images
            ? _value.images
            : images // ignore: cast_nullable_to_non_nullable
                  as Map<String, File?>,
        weight: freezed == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as double?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        activeImageIndex: null == activeImageIndex
            ? _value.activeImageIndex
            : activeImageIndex // ignore: cast_nullable_to_non_nullable
                  as int,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AddPhotoProgressStateImplCopyWith<$Res>
    implements $AddPhotoProgressStateCopyWith<$Res> {
  factory _$$AddPhotoProgressStateImplCopyWith(
    _$AddPhotoProgressStateImpl value,
    $Res Function(_$AddPhotoProgressStateImpl) then,
  ) = __$$AddPhotoProgressStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    Map<String, File?> images,
    double? weight,
    DateTime? date,
    String? errorMsg,
    int activeImageIndex,
  });
}

/// @nodoc
class __$$AddPhotoProgressStateImplCopyWithImpl<$Res>
    extends
        _$AddPhotoProgressStateCopyWithImpl<$Res, _$AddPhotoProgressStateImpl>
    implements _$$AddPhotoProgressStateImplCopyWith<$Res> {
  __$$AddPhotoProgressStateImplCopyWithImpl(
    _$AddPhotoProgressStateImpl _value,
    $Res Function(_$AddPhotoProgressStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AddPhotoProgressState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? images = null,
    Object? weight = freezed,
    Object? date = freezed,
    Object? errorMsg = freezed,
    Object? activeImageIndex = null,
  }) {
    return _then(
      _$AddPhotoProgressStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        images: null == images
            ? _value._images
            : images // ignore: cast_nullable_to_non_nullable
                  as Map<String, File?>,
        weight: freezed == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as double?,
        date: freezed == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        activeImageIndex: null == activeImageIndex
            ? _value.activeImageIndex
            : activeImageIndex // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$AddPhotoProgressStateImpl implements _AddPhotoProgressState {
  const _$AddPhotoProgressStateImpl({
    this.requestState = RequestState.init,
    Map<String, File?> images = const {
      "front": null,
      "side": null,
      "back": null,
    },
    this.weight,
    this.date,
    this.errorMsg,
    this.activeImageIndex = 0,
  }) : _images = images;

  @override
  @JsonKey()
  final RequestState requestState;
  final Map<String, File?> _images;
  @override
  @JsonKey()
  Map<String, File?> get images {
    if (_images is EqualUnmodifiableMapView) return _images;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_images);
  }

  @override
  final double? weight;
  @override
  final DateTime? date;
  @override
  final String? errorMsg;
  @override
  @JsonKey()
  final int activeImageIndex;

  @override
  String toString() {
    return 'AddPhotoProgressState(requestState: $requestState, images: $images, weight: $weight, date: $date, errorMsg: $errorMsg, activeImageIndex: $activeImageIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AddPhotoProgressStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            const DeepCollectionEquality().equals(other._images, _images) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg) &&
            (identical(other.activeImageIndex, activeImageIndex) ||
                other.activeImageIndex == activeImageIndex));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    const DeepCollectionEquality().hash(_images),
    weight,
    date,
    errorMsg,
    activeImageIndex,
  );

  /// Create a copy of AddPhotoProgressState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AddPhotoProgressStateImplCopyWith<_$AddPhotoProgressStateImpl>
  get copyWith =>
      __$$AddPhotoProgressStateImplCopyWithImpl<_$AddPhotoProgressStateImpl>(
        this,
        _$identity,
      );
}

abstract class _AddPhotoProgressState implements AddPhotoProgressState {
  const factory _AddPhotoProgressState({
    RequestState requestState,
    Map<String, File?> images,
    double? weight,
    DateTime? date,
    String? errorMsg,
    int activeImageIndex,
  }) = _$AddPhotoProgressStateImpl;

  @override
  RequestState get requestState;
  @override
  Map<String, File?> get images;
  @override
  double? get weight;
  @override
  DateTime? get date;
  @override
  String? get errorMsg;
  @override
  int get activeImageIndex;

  /// Create a copy of AddPhotoProgressState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AddPhotoProgressStateImplCopyWith<_$AddPhotoProgressStateImpl>
  get copyWith => throw _privateConstructorUsedError;
}
