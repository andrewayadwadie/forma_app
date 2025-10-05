part of 'calcultor_steps_bloc.dart';

@freezed
class CalcultorStepsState with _$CalcultorStepsState {
  const factory CalcultorStepsState(
      {@Default(RequestState.init) RequestState requestState,
      @Default(18) int age,
      @Default(128) int weight,
      @Default(175) int height,
      @Default(ActivityLevelsEnum.light) ActivityLevelsEnum activityLevels,
      @Default(GoalEnum.fattLoss) GoalEnum goal,
      TdeeModel? resultModel,
      String? errorMsg}) = _CalcultorStepsState;
}
