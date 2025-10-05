part of 'switch_bloc.dart';

@freezed
class SwitchState with _$SwitchState {
  const factory SwitchState({
    @Default(0) int workoutIndex,
  }) = _SwitchState;
}
