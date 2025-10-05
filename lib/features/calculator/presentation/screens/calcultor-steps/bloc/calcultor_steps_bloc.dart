import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../../../../core/enums/request_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/errors/failure.dart';
import '../../../../data/models/tdee_model.dart';
import '../../../../domain/usecase/calculate_tdee_usecase.dart';
import '../enums/activity_levels_enum.dart';
import '../enums/calcultor_fields_enum.dart';
import '../enums/goal_enum.dart';

part 'calcultor_steps_bloc.freezed.dart';
part 'calcultor_steps_event.dart';
part 'calcultor_steps_state.dart';

@injectable
class CalcultorStepsBloc
    extends Bloc<CalcultorStepsEvent, CalcultorStepsState> {
  final CalculateTdeeUseCase calculateTdee;
  CalcultorStepsBloc(this.calculateTdee) : super(CalcultorStepsState()) {
    on<_Started>((event, emit) {});
    on<_UpdateField>((event, emit) {
      switch (event.field) {
        case CalcultorFieldsEnum.age:
          emit(state.copyWith(age: event.value));
        case CalcultorFieldsEnum.height:
          emit(state.copyWith(height: event.value));
        case CalcultorFieldsEnum.weight:
          emit(state.copyWith(weight: event.value));
        case CalcultorFieldsEnum.goal:
          emit(state.copyWith(goal: event.value));
        case CalcultorFieldsEnum.activity:
          emit(state.copyWith(
              activityLevels: event.value as ActivityLevelsEnum));
      }
    });
    on<_Submit>((event, emit) async {
      final Either<Failure, TdeeModel> response =
          await calculateTdee(TdeeParams(
        age: state.age,
        height: state.height,
        weight: state.weight,
        goal: state.goal,
        activityLevels: state.activityLevels,
      ));
      response.fold((l) {
        log("l${l.message}");
        emit(state.copyWith(
            requestState: RequestState.error, errorMsg: l.message));
      }, (r) {
        log("r ${r.calories}");
        emit(state.copyWith(resultModel: r, requestState: RequestState.loaded));
      });
    });
  }
}
