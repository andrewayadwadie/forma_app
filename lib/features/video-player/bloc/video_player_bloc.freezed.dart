// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'video_player_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$VideoPlayerEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )
    started,
    required TResult Function() play,
    required TResult Function() pause,
    required TResult Function(Duration duration) seek,
    required TResult Function(Duration position) updatePosition,
    required TResult Function() toggleMute,
    required TResult Function() toggleFullScreen,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult? Function()? play,
    TResult? Function()? pause,
    TResult? Function(Duration duration)? seek,
    TResult? Function(Duration position)? updatePosition,
    TResult? Function()? toggleMute,
    TResult? Function()? toggleFullScreen,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult Function()? play,
    TResult Function()? pause,
    TResult Function(Duration duration)? seek,
    TResult Function(Duration position)? updatePosition,
    TResult Function()? toggleMute,
    TResult Function()? toggleFullScreen,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Play value) play,
    required TResult Function(_Pause value) pause,
    required TResult Function(_Seek value) seek,
    required TResult Function(_UpdatePosition value) updatePosition,
    required TResult Function(_ToggleMute value) toggleMute,
    required TResult Function(_ToggleFullScreen value) toggleFullScreen,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Play value)? play,
    TResult? Function(_Pause value)? pause,
    TResult? Function(_Seek value)? seek,
    TResult? Function(_UpdatePosition value)? updatePosition,
    TResult? Function(_ToggleMute value)? toggleMute,
    TResult? Function(_ToggleFullScreen value)? toggleFullScreen,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Play value)? play,
    TResult Function(_Pause value)? pause,
    TResult Function(_Seek value)? seek,
    TResult Function(_UpdatePosition value)? updatePosition,
    TResult Function(_ToggleMute value)? toggleMute,
    TResult Function(_ToggleFullScreen value)? toggleFullScreen,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideoPlayerEventCopyWith<$Res> {
  factory $VideoPlayerEventCopyWith(
    VideoPlayerEvent value,
    $Res Function(VideoPlayerEvent) then,
  ) = _$VideoPlayerEventCopyWithImpl<$Res, VideoPlayerEvent>;
}

/// @nodoc
class _$VideoPlayerEventCopyWithImpl<$Res, $Val extends VideoPlayerEvent>
    implements $VideoPlayerEventCopyWith<$Res> {
  _$VideoPlayerEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$StartedImplCopyWith<$Res> {
  factory _$$StartedImplCopyWith(
    _$StartedImpl value,
    $Res Function(_$StartedImpl) then,
  ) = __$$StartedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({
    String videoUrl,
    bool isFullScreen,
    VideoContollerBarBuilder? barBuilder,
  });
}

/// @nodoc
class __$$StartedImplCopyWithImpl<$Res>
    extends _$VideoPlayerEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? videoUrl = null,
    Object? isFullScreen = null,
    Object? barBuilder = freezed,
  }) {
    return _then(
      _$StartedImpl(
        null == videoUrl
            ? _value.videoUrl
            : videoUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        null == isFullScreen
            ? _value.isFullScreen
            : isFullScreen // ignore: cast_nullable_to_non_nullable
                  as bool,
        barBuilder: freezed == barBuilder
            ? _value.barBuilder
            : barBuilder // ignore: cast_nullable_to_non_nullable
                  as VideoContollerBarBuilder?,
      ),
    );
  }
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl(this.videoUrl, this.isFullScreen, {this.barBuilder});

  @override
  final String videoUrl;
  @override
  final bool isFullScreen;
  @override
  final VideoContollerBarBuilder? barBuilder;

  @override
  String toString() {
    return 'VideoPlayerEvent.started(videoUrl: $videoUrl, isFullScreen: $isFullScreen, barBuilder: $barBuilder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StartedImpl &&
            (identical(other.videoUrl, videoUrl) ||
                other.videoUrl == videoUrl) &&
            (identical(other.isFullScreen, isFullScreen) ||
                other.isFullScreen == isFullScreen) &&
            (identical(other.barBuilder, barBuilder) ||
                other.barBuilder == barBuilder));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, videoUrl, isFullScreen, barBuilder);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      __$$StartedImplCopyWithImpl<_$StartedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )
    started,
    required TResult Function() play,
    required TResult Function() pause,
    required TResult Function(Duration duration) seek,
    required TResult Function(Duration position) updatePosition,
    required TResult Function() toggleMute,
    required TResult Function() toggleFullScreen,
  }) {
    return started(videoUrl, isFullScreen, barBuilder);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult? Function()? play,
    TResult? Function()? pause,
    TResult? Function(Duration duration)? seek,
    TResult? Function(Duration position)? updatePosition,
    TResult? Function()? toggleMute,
    TResult? Function()? toggleFullScreen,
  }) {
    return started?.call(videoUrl, isFullScreen, barBuilder);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult Function()? play,
    TResult Function()? pause,
    TResult Function(Duration duration)? seek,
    TResult Function(Duration position)? updatePosition,
    TResult Function()? toggleMute,
    TResult Function()? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(videoUrl, isFullScreen, barBuilder);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Play value) play,
    required TResult Function(_Pause value) pause,
    required TResult Function(_Seek value) seek,
    required TResult Function(_UpdatePosition value) updatePosition,
    required TResult Function(_ToggleMute value) toggleMute,
    required TResult Function(_ToggleFullScreen value) toggleFullScreen,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Play value)? play,
    TResult? Function(_Pause value)? pause,
    TResult? Function(_Seek value)? seek,
    TResult? Function(_UpdatePosition value)? updatePosition,
    TResult? Function(_ToggleMute value)? toggleMute,
    TResult? Function(_ToggleFullScreen value)? toggleFullScreen,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Play value)? play,
    TResult Function(_Pause value)? pause,
    TResult Function(_Seek value)? seek,
    TResult Function(_UpdatePosition value)? updatePosition,
    TResult Function(_ToggleMute value)? toggleMute,
    TResult Function(_ToggleFullScreen value)? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements VideoPlayerEvent {
  const factory _Started(
    String videoUrl,
    bool isFullScreen, {
    VideoContollerBarBuilder? barBuilder,
  }) = _$StartedImpl;

  String get videoUrl;
  bool get isFullScreen;
  VideoContollerBarBuilder? get barBuilder;

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StartedImplCopyWith<_$StartedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$PlayImplCopyWith<$Res> {
  factory _$$PlayImplCopyWith(
    _$PlayImpl value,
    $Res Function(_$PlayImpl) then,
  ) = __$$PlayImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PlayImplCopyWithImpl<$Res>
    extends _$VideoPlayerEventCopyWithImpl<$Res, _$PlayImpl>
    implements _$$PlayImplCopyWith<$Res> {
  __$$PlayImplCopyWithImpl(_$PlayImpl _value, $Res Function(_$PlayImpl) _then)
    : super(_value, _then);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$PlayImpl implements _Play {
  const _$PlayImpl();

  @override
  String toString() {
    return 'VideoPlayerEvent.play()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PlayImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )
    started,
    required TResult Function() play,
    required TResult Function() pause,
    required TResult Function(Duration duration) seek,
    required TResult Function(Duration position) updatePosition,
    required TResult Function() toggleMute,
    required TResult Function() toggleFullScreen,
  }) {
    return play();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult? Function()? play,
    TResult? Function()? pause,
    TResult? Function(Duration duration)? seek,
    TResult? Function(Duration position)? updatePosition,
    TResult? Function()? toggleMute,
    TResult? Function()? toggleFullScreen,
  }) {
    return play?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult Function()? play,
    TResult Function()? pause,
    TResult Function(Duration duration)? seek,
    TResult Function(Duration position)? updatePosition,
    TResult Function()? toggleMute,
    TResult Function()? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (play != null) {
      return play();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Play value) play,
    required TResult Function(_Pause value) pause,
    required TResult Function(_Seek value) seek,
    required TResult Function(_UpdatePosition value) updatePosition,
    required TResult Function(_ToggleMute value) toggleMute,
    required TResult Function(_ToggleFullScreen value) toggleFullScreen,
  }) {
    return play(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Play value)? play,
    TResult? Function(_Pause value)? pause,
    TResult? Function(_Seek value)? seek,
    TResult? Function(_UpdatePosition value)? updatePosition,
    TResult? Function(_ToggleMute value)? toggleMute,
    TResult? Function(_ToggleFullScreen value)? toggleFullScreen,
  }) {
    return play?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Play value)? play,
    TResult Function(_Pause value)? pause,
    TResult Function(_Seek value)? seek,
    TResult Function(_UpdatePosition value)? updatePosition,
    TResult Function(_ToggleMute value)? toggleMute,
    TResult Function(_ToggleFullScreen value)? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (play != null) {
      return play(this);
    }
    return orElse();
  }
}

abstract class _Play implements VideoPlayerEvent {
  const factory _Play() = _$PlayImpl;
}

/// @nodoc
abstract class _$$PauseImplCopyWith<$Res> {
  factory _$$PauseImplCopyWith(
    _$PauseImpl value,
    $Res Function(_$PauseImpl) then,
  ) = __$$PauseImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$PauseImplCopyWithImpl<$Res>
    extends _$VideoPlayerEventCopyWithImpl<$Res, _$PauseImpl>
    implements _$$PauseImplCopyWith<$Res> {
  __$$PauseImplCopyWithImpl(
    _$PauseImpl _value,
    $Res Function(_$PauseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$PauseImpl implements _Pause {
  const _$PauseImpl();

  @override
  String toString() {
    return 'VideoPlayerEvent.pause()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$PauseImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )
    started,
    required TResult Function() play,
    required TResult Function() pause,
    required TResult Function(Duration duration) seek,
    required TResult Function(Duration position) updatePosition,
    required TResult Function() toggleMute,
    required TResult Function() toggleFullScreen,
  }) {
    return pause();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult? Function()? play,
    TResult? Function()? pause,
    TResult? Function(Duration duration)? seek,
    TResult? Function(Duration position)? updatePosition,
    TResult? Function()? toggleMute,
    TResult? Function()? toggleFullScreen,
  }) {
    return pause?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult Function()? play,
    TResult Function()? pause,
    TResult Function(Duration duration)? seek,
    TResult Function(Duration position)? updatePosition,
    TResult Function()? toggleMute,
    TResult Function()? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (pause != null) {
      return pause();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Play value) play,
    required TResult Function(_Pause value) pause,
    required TResult Function(_Seek value) seek,
    required TResult Function(_UpdatePosition value) updatePosition,
    required TResult Function(_ToggleMute value) toggleMute,
    required TResult Function(_ToggleFullScreen value) toggleFullScreen,
  }) {
    return pause(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Play value)? play,
    TResult? Function(_Pause value)? pause,
    TResult? Function(_Seek value)? seek,
    TResult? Function(_UpdatePosition value)? updatePosition,
    TResult? Function(_ToggleMute value)? toggleMute,
    TResult? Function(_ToggleFullScreen value)? toggleFullScreen,
  }) {
    return pause?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Play value)? play,
    TResult Function(_Pause value)? pause,
    TResult Function(_Seek value)? seek,
    TResult Function(_UpdatePosition value)? updatePosition,
    TResult Function(_ToggleMute value)? toggleMute,
    TResult Function(_ToggleFullScreen value)? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (pause != null) {
      return pause(this);
    }
    return orElse();
  }
}

abstract class _Pause implements VideoPlayerEvent {
  const factory _Pause() = _$PauseImpl;
}

/// @nodoc
abstract class _$$SeekImplCopyWith<$Res> {
  factory _$$SeekImplCopyWith(
    _$SeekImpl value,
    $Res Function(_$SeekImpl) then,
  ) = __$$SeekImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Duration duration});
}

/// @nodoc
class __$$SeekImplCopyWithImpl<$Res>
    extends _$VideoPlayerEventCopyWithImpl<$Res, _$SeekImpl>
    implements _$$SeekImplCopyWith<$Res> {
  __$$SeekImplCopyWithImpl(_$SeekImpl _value, $Res Function(_$SeekImpl) _then)
    : super(_value, _then);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null}) {
    return _then(
      _$SeekImpl(
        null == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration,
      ),
    );
  }
}

/// @nodoc

class _$SeekImpl implements _Seek {
  const _$SeekImpl(this.duration);

  @override
  final Duration duration;

  @override
  String toString() {
    return 'VideoPlayerEvent.seek(duration: $duration)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SeekImpl &&
            (identical(other.duration, duration) ||
                other.duration == duration));
  }

  @override
  int get hashCode => Object.hash(runtimeType, duration);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SeekImplCopyWith<_$SeekImpl> get copyWith =>
      __$$SeekImplCopyWithImpl<_$SeekImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )
    started,
    required TResult Function() play,
    required TResult Function() pause,
    required TResult Function(Duration duration) seek,
    required TResult Function(Duration position) updatePosition,
    required TResult Function() toggleMute,
    required TResult Function() toggleFullScreen,
  }) {
    return seek(duration);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult? Function()? play,
    TResult? Function()? pause,
    TResult? Function(Duration duration)? seek,
    TResult? Function(Duration position)? updatePosition,
    TResult? Function()? toggleMute,
    TResult? Function()? toggleFullScreen,
  }) {
    return seek?.call(duration);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult Function()? play,
    TResult Function()? pause,
    TResult Function(Duration duration)? seek,
    TResult Function(Duration position)? updatePosition,
    TResult Function()? toggleMute,
    TResult Function()? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (seek != null) {
      return seek(duration);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Play value) play,
    required TResult Function(_Pause value) pause,
    required TResult Function(_Seek value) seek,
    required TResult Function(_UpdatePosition value) updatePosition,
    required TResult Function(_ToggleMute value) toggleMute,
    required TResult Function(_ToggleFullScreen value) toggleFullScreen,
  }) {
    return seek(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Play value)? play,
    TResult? Function(_Pause value)? pause,
    TResult? Function(_Seek value)? seek,
    TResult? Function(_UpdatePosition value)? updatePosition,
    TResult? Function(_ToggleMute value)? toggleMute,
    TResult? Function(_ToggleFullScreen value)? toggleFullScreen,
  }) {
    return seek?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Play value)? play,
    TResult Function(_Pause value)? pause,
    TResult Function(_Seek value)? seek,
    TResult Function(_UpdatePosition value)? updatePosition,
    TResult Function(_ToggleMute value)? toggleMute,
    TResult Function(_ToggleFullScreen value)? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (seek != null) {
      return seek(this);
    }
    return orElse();
  }
}

abstract class _Seek implements VideoPlayerEvent {
  const factory _Seek(Duration duration) = _$SeekImpl;

  Duration get duration;

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SeekImplCopyWith<_$SeekImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$UpdatePositionImplCopyWith<$Res> {
  factory _$$UpdatePositionImplCopyWith(
    _$UpdatePositionImpl value,
    $Res Function(_$UpdatePositionImpl) then,
  ) = __$$UpdatePositionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Duration position});
}

/// @nodoc
class __$$UpdatePositionImplCopyWithImpl<$Res>
    extends _$VideoPlayerEventCopyWithImpl<$Res, _$UpdatePositionImpl>
    implements _$$UpdatePositionImplCopyWith<$Res> {
  __$$UpdatePositionImplCopyWithImpl(
    _$UpdatePositionImpl _value,
    $Res Function(_$UpdatePositionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? position = null}) {
    return _then(
      _$UpdatePositionImpl(
        null == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as Duration,
      ),
    );
  }
}

/// @nodoc

class _$UpdatePositionImpl implements _UpdatePosition {
  const _$UpdatePositionImpl(this.position);

  @override
  final Duration position;

  @override
  String toString() {
    return 'VideoPlayerEvent.updatePosition(position: $position)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdatePositionImpl &&
            (identical(other.position, position) ||
                other.position == position));
  }

  @override
  int get hashCode => Object.hash(runtimeType, position);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdatePositionImplCopyWith<_$UpdatePositionImpl> get copyWith =>
      __$$UpdatePositionImplCopyWithImpl<_$UpdatePositionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )
    started,
    required TResult Function() play,
    required TResult Function() pause,
    required TResult Function(Duration duration) seek,
    required TResult Function(Duration position) updatePosition,
    required TResult Function() toggleMute,
    required TResult Function() toggleFullScreen,
  }) {
    return updatePosition(position);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult? Function()? play,
    TResult? Function()? pause,
    TResult? Function(Duration duration)? seek,
    TResult? Function(Duration position)? updatePosition,
    TResult? Function()? toggleMute,
    TResult? Function()? toggleFullScreen,
  }) {
    return updatePosition?.call(position);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult Function()? play,
    TResult Function()? pause,
    TResult Function(Duration duration)? seek,
    TResult Function(Duration position)? updatePosition,
    TResult Function()? toggleMute,
    TResult Function()? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (updatePosition != null) {
      return updatePosition(position);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Play value) play,
    required TResult Function(_Pause value) pause,
    required TResult Function(_Seek value) seek,
    required TResult Function(_UpdatePosition value) updatePosition,
    required TResult Function(_ToggleMute value) toggleMute,
    required TResult Function(_ToggleFullScreen value) toggleFullScreen,
  }) {
    return updatePosition(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Play value)? play,
    TResult? Function(_Pause value)? pause,
    TResult? Function(_Seek value)? seek,
    TResult? Function(_UpdatePosition value)? updatePosition,
    TResult? Function(_ToggleMute value)? toggleMute,
    TResult? Function(_ToggleFullScreen value)? toggleFullScreen,
  }) {
    return updatePosition?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Play value)? play,
    TResult Function(_Pause value)? pause,
    TResult Function(_Seek value)? seek,
    TResult Function(_UpdatePosition value)? updatePosition,
    TResult Function(_ToggleMute value)? toggleMute,
    TResult Function(_ToggleFullScreen value)? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (updatePosition != null) {
      return updatePosition(this);
    }
    return orElse();
  }
}

abstract class _UpdatePosition implements VideoPlayerEvent {
  const factory _UpdatePosition(Duration position) = _$UpdatePositionImpl;

  Duration get position;

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdatePositionImplCopyWith<_$UpdatePositionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ToggleMuteImplCopyWith<$Res> {
  factory _$$ToggleMuteImplCopyWith(
    _$ToggleMuteImpl value,
    $Res Function(_$ToggleMuteImpl) then,
  ) = __$$ToggleMuteImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ToggleMuteImplCopyWithImpl<$Res>
    extends _$VideoPlayerEventCopyWithImpl<$Res, _$ToggleMuteImpl>
    implements _$$ToggleMuteImplCopyWith<$Res> {
  __$$ToggleMuteImplCopyWithImpl(
    _$ToggleMuteImpl _value,
    $Res Function(_$ToggleMuteImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ToggleMuteImpl implements _ToggleMute {
  const _$ToggleMuteImpl();

  @override
  String toString() {
    return 'VideoPlayerEvent.toggleMute()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ToggleMuteImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )
    started,
    required TResult Function() play,
    required TResult Function() pause,
    required TResult Function(Duration duration) seek,
    required TResult Function(Duration position) updatePosition,
    required TResult Function() toggleMute,
    required TResult Function() toggleFullScreen,
  }) {
    return toggleMute();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult? Function()? play,
    TResult? Function()? pause,
    TResult? Function(Duration duration)? seek,
    TResult? Function(Duration position)? updatePosition,
    TResult? Function()? toggleMute,
    TResult? Function()? toggleFullScreen,
  }) {
    return toggleMute?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult Function()? play,
    TResult Function()? pause,
    TResult Function(Duration duration)? seek,
    TResult Function(Duration position)? updatePosition,
    TResult Function()? toggleMute,
    TResult Function()? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (toggleMute != null) {
      return toggleMute();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Play value) play,
    required TResult Function(_Pause value) pause,
    required TResult Function(_Seek value) seek,
    required TResult Function(_UpdatePosition value) updatePosition,
    required TResult Function(_ToggleMute value) toggleMute,
    required TResult Function(_ToggleFullScreen value) toggleFullScreen,
  }) {
    return toggleMute(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Play value)? play,
    TResult? Function(_Pause value)? pause,
    TResult? Function(_Seek value)? seek,
    TResult? Function(_UpdatePosition value)? updatePosition,
    TResult? Function(_ToggleMute value)? toggleMute,
    TResult? Function(_ToggleFullScreen value)? toggleFullScreen,
  }) {
    return toggleMute?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Play value)? play,
    TResult Function(_Pause value)? pause,
    TResult Function(_Seek value)? seek,
    TResult Function(_UpdatePosition value)? updatePosition,
    TResult Function(_ToggleMute value)? toggleMute,
    TResult Function(_ToggleFullScreen value)? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (toggleMute != null) {
      return toggleMute(this);
    }
    return orElse();
  }
}

abstract class _ToggleMute implements VideoPlayerEvent {
  const factory _ToggleMute() = _$ToggleMuteImpl;
}

/// @nodoc
abstract class _$$ToggleFullScreenImplCopyWith<$Res> {
  factory _$$ToggleFullScreenImplCopyWith(
    _$ToggleFullScreenImpl value,
    $Res Function(_$ToggleFullScreenImpl) then,
  ) = __$$ToggleFullScreenImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ToggleFullScreenImplCopyWithImpl<$Res>
    extends _$VideoPlayerEventCopyWithImpl<$Res, _$ToggleFullScreenImpl>
    implements _$$ToggleFullScreenImplCopyWith<$Res> {
  __$$ToggleFullScreenImplCopyWithImpl(
    _$ToggleFullScreenImpl _value,
    $Res Function(_$ToggleFullScreenImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VideoPlayerEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ToggleFullScreenImpl implements _ToggleFullScreen {
  const _$ToggleFullScreenImpl();

  @override
  String toString() {
    return 'VideoPlayerEvent.toggleFullScreen()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ToggleFullScreenImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )
    started,
    required TResult Function() play,
    required TResult Function() pause,
    required TResult Function(Duration duration) seek,
    required TResult Function(Duration position) updatePosition,
    required TResult Function() toggleMute,
    required TResult Function() toggleFullScreen,
  }) {
    return toggleFullScreen();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult? Function()? play,
    TResult? Function()? pause,
    TResult? Function(Duration duration)? seek,
    TResult? Function(Duration position)? updatePosition,
    TResult? Function()? toggleMute,
    TResult? Function()? toggleFullScreen,
  }) {
    return toggleFullScreen?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(
      String videoUrl,
      bool isFullScreen,
      VideoContollerBarBuilder? barBuilder,
    )?
    started,
    TResult Function()? play,
    TResult Function()? pause,
    TResult Function(Duration duration)? seek,
    TResult Function(Duration position)? updatePosition,
    TResult Function()? toggleMute,
    TResult Function()? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (toggleFullScreen != null) {
      return toggleFullScreen();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_Play value) play,
    required TResult Function(_Pause value) pause,
    required TResult Function(_Seek value) seek,
    required TResult Function(_UpdatePosition value) updatePosition,
    required TResult Function(_ToggleMute value) toggleMute,
    required TResult Function(_ToggleFullScreen value) toggleFullScreen,
  }) {
    return toggleFullScreen(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_Play value)? play,
    TResult? Function(_Pause value)? pause,
    TResult? Function(_Seek value)? seek,
    TResult? Function(_UpdatePosition value)? updatePosition,
    TResult? Function(_ToggleMute value)? toggleMute,
    TResult? Function(_ToggleFullScreen value)? toggleFullScreen,
  }) {
    return toggleFullScreen?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_Play value)? play,
    TResult Function(_Pause value)? pause,
    TResult Function(_Seek value)? seek,
    TResult Function(_UpdatePosition value)? updatePosition,
    TResult Function(_ToggleMute value)? toggleMute,
    TResult Function(_ToggleFullScreen value)? toggleFullScreen,
    required TResult orElse(),
  }) {
    if (toggleFullScreen != null) {
      return toggleFullScreen(this);
    }
    return orElse();
  }
}

abstract class _ToggleFullScreen implements VideoPlayerEvent {
  const factory _ToggleFullScreen() = _$ToggleFullScreenImpl;
}

/// @nodoc
mixin _$VideoPlayerState {
  RequestState get requestState => throw _privateConstructorUsedError;
  String? get url => throw _privateConstructorUsedError;
  bool get isFullScreen => throw _privateConstructorUsedError;
  bool get isMute => throw _privateConstructorUsedError;
  bool get isPlaying => throw _privateConstructorUsedError;
  Duration? get position => throw _privateConstructorUsedError;
  Duration? get duration => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;
  VideoContollerBarBuilder? get barBuilder =>
      throw _privateConstructorUsedError;

  /// Create a copy of VideoPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VideoPlayerStateCopyWith<VideoPlayerState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VideoPlayerStateCopyWith<$Res> {
  factory $VideoPlayerStateCopyWith(
    VideoPlayerState value,
    $Res Function(VideoPlayerState) then,
  ) = _$VideoPlayerStateCopyWithImpl<$Res, VideoPlayerState>;
  @useResult
  $Res call({
    RequestState requestState,
    String? url,
    bool isFullScreen,
    bool isMute,
    bool isPlaying,
    Duration? position,
    Duration? duration,
    String? errorMsg,
    VideoContollerBarBuilder? barBuilder,
  });
}

/// @nodoc
class _$VideoPlayerStateCopyWithImpl<$Res, $Val extends VideoPlayerState>
    implements $VideoPlayerStateCopyWith<$Res> {
  _$VideoPlayerStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VideoPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? url = freezed,
    Object? isFullScreen = null,
    Object? isMute = null,
    Object? isPlaying = null,
    Object? position = freezed,
    Object? duration = freezed,
    Object? errorMsg = freezed,
    Object? barBuilder = freezed,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        isFullScreen: null == isFullScreen
            ? _value.isFullScreen
            : isFullScreen // ignore: cast_nullable_to_non_nullable
                  as bool,
        isMute: null == isMute
            ? _value.isMute
            : isMute // ignore: cast_nullable_to_non_nullable
                  as bool,
        isPlaying: null == isPlaying
            ? _value.isPlaying
            : isPlaying // ignore: cast_nullable_to_non_nullable
                  as bool,
        position: freezed == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as Duration?,
        duration: freezed == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        barBuilder: freezed == barBuilder
            ? _value.barBuilder
            : barBuilder // ignore: cast_nullable_to_non_nullable
                  as VideoContollerBarBuilder?,
      ) as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VideoPlayerStateImplCopyWith<$Res>
    implements $VideoPlayerStateCopyWith<$Res> {
  factory _$$VideoPlayerStateImplCopyWith(
    _$VideoPlayerStateImpl value,
    $Res Function(_$VideoPlayerStateImpl) then,
  ) = __$$VideoPlayerStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    String? url,
    bool isFullScreen,
    bool isMute,
    bool isPlaying,
    Duration? position,
    Duration? duration,
    String? errorMsg,
    VideoContollerBarBuilder? barBuilder,
  });
}

/// @nodoc
class __$$VideoPlayerStateImplCopyWithImpl<$Res>
    extends _$VideoPlayerStateCopyWithImpl<$Res, _$VideoPlayerStateImpl>
    implements _$$VideoPlayerStateImplCopyWith<$Res> {
  __$$VideoPlayerStateImplCopyWithImpl(
    _$VideoPlayerStateImpl _value,
    $Res Function(_$VideoPlayerStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VideoPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? url = freezed,
    Object? isFullScreen = null,
    Object? isMute = null,
    Object? isPlaying = null,
    Object? position = freezed,
    Object? duration = freezed,
    Object? errorMsg = freezed,
    Object? barBuilder = freezed,
  }) {
    return _then(
      _$VideoPlayerStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        url: freezed == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String?,
        isFullScreen: null == isFullScreen
            ? _value.isFullScreen
            : isFullScreen // ignore: cast_nullable_to_non_nullable
                  as bool,
        isMute: null == isMute
            ? _value.isMute
            : isMute // ignore: cast_nullable_to_non_nullable
                  as bool,
        isPlaying: null == isPlaying
            ? _value.isPlaying
            : isPlaying // ignore: cast_nullable_to_non_nullable
                  as bool,
        position: freezed == position
            ? _value.position
            : position // ignore: cast_nullable_to_non_nullable
                  as Duration?,
        duration: freezed == duration
            ? _value.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as Duration?,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        barBuilder: freezed == barBuilder
            ? _value.barBuilder
            : barBuilder // ignore: cast_nullable_to_non_nullable
                  as VideoContollerBarBuilder?,
      ),
    );
  }
}

/// @nodoc

class _$VideoPlayerStateImpl implements _VideoPlayerState {
  const _$VideoPlayerStateImpl({
    this.requestState = RequestState.init,
    this.url,
    this.isFullScreen = false,
    this.isMute = false,
    this.isPlaying = true,
    this.position,
    this.duration,
    this.errorMsg,
    this.barBuilder,
  });

  @override
  @JsonKey()
  final RequestState requestState;
  @override
  final String? url;
  @override
  @JsonKey()
  final bool isFullScreen;
  @override
  @JsonKey()
  final bool isMute;
  @override
  @JsonKey()
  final bool isPlaying;
  @override
  final Duration? position;
  @override
  final Duration? duration;
  @override
  final String? errorMsg;
  @override
  final VideoContollerBarBuilder? barBuilder;

  @override
  String toString() {
    return 'VideoPlayerState(requestState: $requestState, url: $url, isFullScreen: $isFullScreen, isMute: $isMute, isPlaying: $isPlaying, position: $position, duration: $duration, errorMsg: $errorMsg, barBuilder: $barBuilder)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VideoPlayerStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.isFullScreen, isFullScreen) ||
                other.isFullScreen == isFullScreen) &&
            (identical(other.isMute, isMute) || other.isMute == isMute) &&
            (identical(other.isPlaying, isPlaying) ||
                other.isPlaying == isPlaying) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg) &&
            (identical(other.barBuilder, barBuilder) ||
                other.barBuilder == barBuilder));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    url,
    isFullScreen,
    isMute,
    isPlaying,
    position,
    duration,
    errorMsg,
    barBuilder,
  );

  /// Create a copy of VideoPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VideoPlayerStateImplCopyWith<_$VideoPlayerStateImpl> get copyWith =>
      __$$VideoPlayerStateImplCopyWithImpl<_$VideoPlayerStateImpl>(
        this,
        _$identity,
      );
}

abstract class _VideoPlayerState implements VideoPlayerState {
  const factory _VideoPlayerState({
    RequestState requestState,
    String? url,
    bool isFullScreen,
    bool isMute,
    bool isPlaying,
    Duration? position,
    Duration? duration,
    String? errorMsg,
    VideoContollerBarBuilder? barBuilder,
  }) = _$VideoPlayerStateImpl;

  @override
  RequestState get requestState;
  @override
  String? get url;
  @override
  bool get isFullScreen;
  @override
  bool get isMute;
  @override
  bool get isPlaying;
  @override
  Duration? get position;
  @override
  Duration? get duration;
  @override
  String? get errorMsg;
  @override
  VideoContollerBarBuilder? get barBuilder;

  /// Create a copy of VideoPlayerState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VideoPlayerStateImplCopyWith<_$VideoPlayerStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
