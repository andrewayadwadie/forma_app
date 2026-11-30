// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'quiz_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$QuizEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() nextQuestion,
    required TResult Function(int answerId, int questionId) answerQuestion,
    required TResult Function() submit,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? nextQuestion,
    TResult? Function(int answerId, int questionId)? answerQuestion,
    TResult? Function()? submit,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? nextQuestion,
    TResult Function(int answerId, int questionId)? answerQuestion,
    TResult Function()? submit,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_AnswerQuestion value) answerQuestion,
    required TResult Function(_Submit value) submit,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_AnswerQuestion value)? answerQuestion,
    TResult? Function(_Submit value)? submit,
  }) => throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_AnswerQuestion value)? answerQuestion,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizEventCopyWith<$Res> {
  factory $QuizEventCopyWith(QuizEvent value, $Res Function(QuizEvent) then) =
      _$QuizEventCopyWithImpl<$Res, QuizEvent>;
}

/// @nodoc
class _$QuizEventCopyWithImpl<$Res, $Val extends QuizEvent>
    implements $QuizEventCopyWith<$Res> {
  _$QuizEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizEvent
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
    extends _$QuizEventCopyWithImpl<$Res, _$StartedImpl>
    implements _$$StartedImplCopyWith<$Res> {
  __$$StartedImplCopyWithImpl(
    _$StartedImpl _value,
    $Res Function(_$StartedImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$StartedImpl implements _Started {
  const _$StartedImpl();

  @override
  String toString() {
    return 'QuizEvent.started()';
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
    required TResult Function() nextQuestion,
    required TResult Function(int answerId, int questionId) answerQuestion,
    required TResult Function() submit,
  }) {
    return started();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? nextQuestion,
    TResult? Function(int answerId, int questionId)? answerQuestion,
    TResult? Function()? submit,
  }) {
    return started?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? nextQuestion,
    TResult Function(int answerId, int questionId)? answerQuestion,
    TResult Function()? submit,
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
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_AnswerQuestion value) answerQuestion,
    required TResult Function(_Submit value) submit,
  }) {
    return started(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_AnswerQuestion value)? answerQuestion,
    TResult? Function(_Submit value)? submit,
  }) {
    return started?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_AnswerQuestion value)? answerQuestion,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (started != null) {
      return started(this);
    }
    return orElse();
  }
}

abstract class _Started implements QuizEvent {
  const factory _Started() = _$StartedImpl;
}

/// @nodoc
abstract class _$$NextQuestionImplCopyWith<$Res> {
  factory _$$NextQuestionImplCopyWith(
    _$NextQuestionImpl value,
    $Res Function(_$NextQuestionImpl) then,
  ) = __$$NextQuestionImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$NextQuestionImplCopyWithImpl<$Res>
    extends _$QuizEventCopyWithImpl<$Res, _$NextQuestionImpl>
    implements _$$NextQuestionImplCopyWith<$Res> {
  __$$NextQuestionImplCopyWithImpl(
    _$NextQuestionImpl _value,
    $Res Function(_$NextQuestionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$NextQuestionImpl implements _NextQuestion {
  const _$NextQuestionImpl();

  @override
  String toString() {
    return 'QuizEvent.nextQuestion()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$NextQuestionImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() nextQuestion,
    required TResult Function(int answerId, int questionId) answerQuestion,
    required TResult Function() submit,
  }) {
    return nextQuestion();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? nextQuestion,
    TResult? Function(int answerId, int questionId)? answerQuestion,
    TResult? Function()? submit,
  }) {
    return nextQuestion?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? nextQuestion,
    TResult Function(int answerId, int questionId)? answerQuestion,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    if (nextQuestion != null) {
      return nextQuestion();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_AnswerQuestion value) answerQuestion,
    required TResult Function(_Submit value) submit,
  }) {
    return nextQuestion(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_AnswerQuestion value)? answerQuestion,
    TResult? Function(_Submit value)? submit,
  }) {
    return nextQuestion?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_AnswerQuestion value)? answerQuestion,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (nextQuestion != null) {
      return nextQuestion(this);
    }
    return orElse();
  }
}

abstract class _NextQuestion implements QuizEvent {
  const factory _NextQuestion() = _$NextQuestionImpl;
}

/// @nodoc
abstract class _$$AnswerQuestionImplCopyWith<$Res> {
  factory _$$AnswerQuestionImplCopyWith(
    _$AnswerQuestionImpl value,
    $Res Function(_$AnswerQuestionImpl) then,
  ) = __$$AnswerQuestionImplCopyWithImpl<$Res>;
  @useResult
  $Res call({int answerId, int questionId});
}

/// @nodoc
class __$$AnswerQuestionImplCopyWithImpl<$Res>
    extends _$QuizEventCopyWithImpl<$Res, _$AnswerQuestionImpl>
    implements _$$AnswerQuestionImplCopyWith<$Res> {
  __$$AnswerQuestionImplCopyWithImpl(
    _$AnswerQuestionImpl _value,
    $Res Function(_$AnswerQuestionImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? answerId = null, Object? questionId = null}) {
    return _then(
      _$AnswerQuestionImpl(
        answerId: null == answerId
            ? _value.answerId
            : answerId // ignore: cast_nullable_to_non_nullable
                  as int,
        questionId: null == questionId
            ? _value.questionId
            : questionId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$AnswerQuestionImpl implements _AnswerQuestion {
  const _$AnswerQuestionImpl({
    required this.answerId,
    required this.questionId,
  });

  @override
  final int answerId;
  @override
  final int questionId;

  @override
  String toString() {
    return 'QuizEvent.answerQuestion(answerId: $answerId, questionId: $questionId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnswerQuestionImpl &&
            (identical(other.answerId, answerId) ||
                other.answerId == answerId) &&
            (identical(other.questionId, questionId) ||
                other.questionId == questionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, answerId, questionId);

  /// Create a copy of QuizEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AnswerQuestionImplCopyWith<_$AnswerQuestionImpl> get copyWith =>
      __$$AnswerQuestionImplCopyWithImpl<_$AnswerQuestionImpl>(
        this,
        _$identity,
      );

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() nextQuestion,
    required TResult Function(int answerId, int questionId) answerQuestion,
    required TResult Function() submit,
  }) {
    return answerQuestion(answerId, questionId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? nextQuestion,
    TResult? Function(int answerId, int questionId)? answerQuestion,
    TResult? Function()? submit,
  }) {
    return answerQuestion?.call(answerId, questionId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? nextQuestion,
    TResult Function(int answerId, int questionId)? answerQuestion,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    if (answerQuestion != null) {
      return answerQuestion(answerId, questionId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_AnswerQuestion value) answerQuestion,
    required TResult Function(_Submit value) submit,
  }) {
    return answerQuestion(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_AnswerQuestion value)? answerQuestion,
    TResult? Function(_Submit value)? submit,
  }) {
    return answerQuestion?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_AnswerQuestion value)? answerQuestion,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (answerQuestion != null) {
      return answerQuestion(this);
    }
    return orElse();
  }
}

abstract class _AnswerQuestion implements QuizEvent {
  const factory _AnswerQuestion({
    required int answerId,
    required int questionId,
  }) = _$AnswerQuestionImpl;

  int get answerId;
  int get questionId;

  /// Create a copy of QuizEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AnswerQuestionImplCopyWith<_$AnswerQuestionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$SubmitImplCopyWith<$Res> {
  factory _$$SubmitImplCopyWith(
    _$SubmitImpl value,
    $Res Function(_$SubmitImpl) then,
  ) = __$$SubmitImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$SubmitImplCopyWithImpl<$Res>
    extends _$QuizEventCopyWithImpl<$Res, _$SubmitImpl>
    implements _$$SubmitImplCopyWith<$Res> {
  __$$SubmitImplCopyWithImpl(
    _$SubmitImpl _value,
    $Res Function(_$SubmitImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$SubmitImpl implements _Submit {
  const _$SubmitImpl();

  @override
  String toString() {
    return 'QuizEvent.submit()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$SubmitImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() started,
    required TResult Function() nextQuestion,
    required TResult Function(int answerId, int questionId) answerQuestion,
    required TResult Function() submit,
  }) {
    return submit();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? started,
    TResult? Function()? nextQuestion,
    TResult? Function(int answerId, int questionId)? answerQuestion,
    TResult? Function()? submit,
  }) {
    return submit?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? started,
    TResult Function()? nextQuestion,
    TResult Function(int answerId, int questionId)? answerQuestion,
    TResult Function()? submit,
    required TResult orElse(),
  }) {
    if (submit != null) {
      return submit();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_Started value) started,
    required TResult Function(_NextQuestion value) nextQuestion,
    required TResult Function(_AnswerQuestion value) answerQuestion,
    required TResult Function(_Submit value) submit,
  }) {
    return submit(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_Started value)? started,
    TResult? Function(_NextQuestion value)? nextQuestion,
    TResult? Function(_AnswerQuestion value)? answerQuestion,
    TResult? Function(_Submit value)? submit,
  }) {
    return submit?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_Started value)? started,
    TResult Function(_NextQuestion value)? nextQuestion,
    TResult Function(_AnswerQuestion value)? answerQuestion,
    TResult Function(_Submit value)? submit,
    required TResult orElse(),
  }) {
    if (submit != null) {
      return submit(this);
    }
    return orElse();
  }
}

abstract class _Submit implements QuizEvent {
  const factory _Submit() = _$SubmitImpl;
}

/// @nodoc
mixin _$QuizState {
  RequestState get requestState => throw _privateConstructorUsedError;
  List<QuestionModel> get questions => throw _privateConstructorUsedError;
  int get currentIndex => throw _privateConstructorUsedError;
  Map<int, int> get selectedAnswersIds => throw _privateConstructorUsedError;
  String? get errorMsg => throw _privateConstructorUsedError;
  ProgramModel? get recommendedProgram => throw _privateConstructorUsedError;

  /// Create a copy of QuizState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $QuizStateCopyWith<QuizState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizStateCopyWith<$Res> {
  factory $QuizStateCopyWith(QuizState value, $Res Function(QuizState) then) =
      _$QuizStateCopyWithImpl<$Res, QuizState>;
  @useResult
  $Res call({
    RequestState requestState,
    List<QuestionModel> questions,
    int currentIndex,
    Map<int, int> selectedAnswersIds,
    String? errorMsg,
    ProgramModel? recommendedProgram,
  });

  $ProgramModelCopyWith<$Res>? get recommendedProgram;
}

/// @nodoc
class _$QuizStateCopyWithImpl<$Res, $Val extends QuizState>
    implements $QuizStateCopyWith<$Res> {
  _$QuizStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of QuizState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? questions = null,
    Object? currentIndex = null,
    Object? selectedAnswersIds = null,
    Object? errorMsg = freezed,
    Object? recommendedProgram = freezed,
  }) {
    return _then(
      _value.copyWith(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        questions: null == questions
            ? _value.questions
            : questions // ignore: cast_nullable_to_non_nullable
                  as List<QuestionModel>,
        currentIndex: null == currentIndex
            ? _value.currentIndex
            : currentIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        selectedAnswersIds: null == selectedAnswersIds
            ? _value.selectedAnswersIds
            : selectedAnswersIds // ignore: cast_nullable_to_non_nullable
                  as Map<int, int>,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        recommendedProgram: freezed == recommendedProgram
            ? _value.recommendedProgram
            : recommendedProgram // ignore: cast_nullable_to_non_nullable
                  as ProgramModel?,
      ) as $Val,
    );
  }

  /// Create a copy of QuizState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProgramModelCopyWith<$Res>? get recommendedProgram {
    if (_value.recommendedProgram == null) {
      return null;
    }

    return $ProgramModelCopyWith<$Res>(_value.recommendedProgram!, (value) {
      return _then(_value.copyWith(recommendedProgram: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$QuizStateImplCopyWith<$Res>
    implements $QuizStateCopyWith<$Res> {
  factory _$$QuizStateImplCopyWith(
    _$QuizStateImpl value,
    $Res Function(_$QuizStateImpl) then,
  ) = __$$QuizStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    RequestState requestState,
    List<QuestionModel> questions,
    int currentIndex,
    Map<int, int> selectedAnswersIds,
    String? errorMsg,
    ProgramModel? recommendedProgram,
  });

  @override
  $ProgramModelCopyWith<$Res>? get recommendedProgram;
}

/// @nodoc
class __$$QuizStateImplCopyWithImpl<$Res>
    extends _$QuizStateCopyWithImpl<$Res, _$QuizStateImpl>
    implements _$$QuizStateImplCopyWith<$Res> {
  __$$QuizStateImplCopyWithImpl(
    _$QuizStateImpl _value,
    $Res Function(_$QuizStateImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of QuizState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? requestState = null,
    Object? questions = null,
    Object? currentIndex = null,
    Object? selectedAnswersIds = null,
    Object? errorMsg = freezed,
    Object? recommendedProgram = freezed,
  }) {
    return _then(
      _$QuizStateImpl(
        requestState: null == requestState
            ? _value.requestState
            : requestState // ignore: cast_nullable_to_non_nullable
                  as RequestState,
        questions: null == questions
            ? _value._questions
            : questions // ignore: cast_nullable_to_non_nullable
                  as List<QuestionModel>,
        currentIndex: null == currentIndex
            ? _value.currentIndex
            : currentIndex // ignore: cast_nullable_to_non_nullable
                  as int,
        selectedAnswersIds: null == selectedAnswersIds
            ? _value._selectedAnswersIds
            : selectedAnswersIds // ignore: cast_nullable_to_non_nullable
                  as Map<int, int>,
        errorMsg: freezed == errorMsg
            ? _value.errorMsg
            : errorMsg // ignore: cast_nullable_to_non_nullable
                  as String?,
        recommendedProgram: freezed == recommendedProgram
            ? _value.recommendedProgram
            : recommendedProgram // ignore: cast_nullable_to_non_nullable
                  as ProgramModel?,
      ),
    );
  }
}

/// @nodoc

class _$QuizStateImpl implements _QuizState {
  const _$QuizStateImpl({
    this.requestState = RequestState.init,
    List<QuestionModel> questions = const [],
    this.currentIndex = 0,
    Map<int, int> selectedAnswersIds = const {},
    this.errorMsg,
    this.recommendedProgram,
  }) : _questions = questions,
       _selectedAnswersIds = selectedAnswersIds;

  @override
  @JsonKey()
  final RequestState requestState;
  final List<QuestionModel> _questions;
  @override
  @JsonKey()
  List<QuestionModel> get questions {
    if (_questions is EqualUnmodifiableListView) return _questions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questions);
  }

  @override
  @JsonKey()
  final int currentIndex;
  final Map<int, int> _selectedAnswersIds;
  @override
  @JsonKey()
  Map<int, int> get selectedAnswersIds {
    if (_selectedAnswersIds is EqualUnmodifiableMapView)
      return _selectedAnswersIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_selectedAnswersIds);
  }

  @override
  final String? errorMsg;
  @override
  final ProgramModel? recommendedProgram;

  @override
  String toString() {
    return 'QuizState(requestState: $requestState, questions: $questions, currentIndex: $currentIndex, selectedAnswersIds: $selectedAnswersIds, errorMsg: $errorMsg, recommendedProgram: $recommendedProgram)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizStateImpl &&
            (identical(other.requestState, requestState) ||
                other.requestState == requestState) &&
            const DeepCollectionEquality().equals(
              other._questions,
              _questions,
            ) &&
            (identical(other.currentIndex, currentIndex) ||
                other.currentIndex == currentIndex) &&
            const DeepCollectionEquality().equals(
              other._selectedAnswersIds,
              _selectedAnswersIds,
            ) &&
            (identical(other.errorMsg, errorMsg) ||
                other.errorMsg == errorMsg) &&
            (identical(other.recommendedProgram, recommendedProgram) ||
                other.recommendedProgram == recommendedProgram));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    requestState,
    const DeepCollectionEquality().hash(_questions),
    currentIndex,
    const DeepCollectionEquality().hash(_selectedAnswersIds),
    errorMsg,
    recommendedProgram,
  );

  /// Create a copy of QuizState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizStateImplCopyWith<_$QuizStateImpl> get copyWith =>
      __$$QuizStateImplCopyWithImpl<_$QuizStateImpl>(this, _$identity);
}

abstract class _QuizState implements QuizState {
  const factory _QuizState({
    RequestState requestState,
    List<QuestionModel> questions,
    int currentIndex,
    Map<int, int> selectedAnswersIds,
    String? errorMsg,
    ProgramModel? recommendedProgram,
  }) = _$QuizStateImpl;

  @override
  RequestState get requestState;
  @override
  List<QuestionModel> get questions;
  @override
  int get currentIndex;
  @override
  Map<int, int> get selectedAnswersIds;
  @override
  String? get errorMsg;
  @override
  ProgramModel? get recommendedProgram;

  /// Create a copy of QuizState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$QuizStateImplCopyWith<_$QuizStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
