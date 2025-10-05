part of 'calcultor_steps_bloc.dart';

@freezed
class CalcultorStepsEvent with _$CalcultorStepsEvent {
  const factory CalcultorStepsEvent.started() = _Started;
  const factory CalcultorStepsEvent.updateField(
      CalcultorFieldsEnum field, dynamic value) = _UpdateField;
  const factory CalcultorStepsEvent.submit() = _Submit;
}
