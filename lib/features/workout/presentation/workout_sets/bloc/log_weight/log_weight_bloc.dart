import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/enums/request_state.dart';

import '../../../../../../core/enums/workout_set_state.dart';
import '../../../../../subscriptions/data/models/subscription-model/subscription_workout_completed.dart';
import '../../../../../subscriptions/data/models/subscription-model/supscrition_set.dart';
import '../../../../data/models/exercise-model/exercise_model.dart';
import '../../../../data/models/progress/progress_response_model.dart';
import '../../../../domain/usecase/update_workout_progress_usecase.dart';

part 'log_weight_event.dart';
part 'log_weight_state.dart';
part 'log_weight_bloc.freezed.dart';

@injectable
class LogWeightBloc extends Bloc<LogWeightEvent, LogWeightState> {
  final UpdateWorkoutProgressUsecase updateWorkoutProgressUsecase;
  LogWeightBloc(this.updateWorkoutProgressUsecase) : super(LogWeightState()) {
    on<_Started>(_onStarted);
    on<_UpdateWeight>(_onUpdateWeight);
    on<_UpdateStates>(_onUpdateStates);
    on<_SubmitWeights>(_onSubmitWeights);
  }
  void _onStarted(_Started event, Emitter<LogWeightState> emit) {
    final List<int> weights = [];
    final List<WrokoutSetState> states = [];
    final List<List<WrokoutSetState>> circuitStates = [];

    // Initialize weights and states
    for (int i = 0; i < event.setsLength; i++) {
      final matchedWorkout = event.subscriptionWorkoutCompleted.firstWhere(
        (completedWorkout) =>
            completedWorkout.weekNumber == event.weekNumber &&
            completedWorkout.dayNumber == event.dayNumber &&
            completedWorkout.circuitIndex == event.circuitIndex &&
            completedWorkout.workoutIndex == event.workoutIndex &&
            completedWorkout.sets!.any((set) => set.setNumber == i + 1),
        orElse: () => SubscriptionWorkoutCompleted(id: ""),
      );

      final weight = matchedWorkout.sets
              ?.firstWhere(
                (setItem) => setItem.setNumber == i + 1,
                orElse: () => SubscriptionSet(id: ""),
              )
              .weight ??
          0;

      weights.add(weight);

      if (weight > 0) {
        states.add(WrokoutSetState.done);
      } else {
        states.add(WrokoutSetState.pending);
      }
    }

    // Initialize circuitStates
    for (int circuitIndex = 0;
        circuitIndex < event.exerciseList.length;
        circuitIndex++) {
      final List<WrokoutSetState> circuitState = [];
      for (int i = 0; i < event.exerciseList[circuitIndex].sets.length; i++) {
        circuitState.add(states[i]);
      }
      circuitStates.add(circuitState);
    }

    emit(state.copyWith(
      weights: weights,
      states: states,
      circuitStates: circuitStates,
      isButtonActive: weights.any((weight) => weight > 0),
    ));
  }

  void _onUpdateWeight(_UpdateWeight event, Emitter<LogWeightState> emit) {
    final updatedWeights = List<int>.from(state.weights);
    updatedWeights[event.index] = event.weight;

    final updatedStates = List<WrokoutSetState>.from(state.states);
    updatedStates[event.index] =
        event.weight > 0 ? WrokoutSetState.done : WrokoutSetState.pending;

    emit(state.copyWith(
      weights: updatedWeights,
      states: updatedStates,
      isButtonActive: updatedWeights.any((weight) => weight > 0),
    ));
  }

  void _onUpdateStates(_UpdateStates event, Emitter<LogWeightState> emit) {
    final updatedCircuitStates =
        List<List<WrokoutSetState>>.from(state.circuitStates);

    for (int i = 0; i < updatedCircuitStates.length; i++) {
      for (int j = 0; j < updatedCircuitStates[i].length; j++) {
        updatedCircuitStates[i][j] = state.states[j];
      }
    }

    emit(state.copyWith(circuitStates: updatedCircuitStates));
  }

  void _onSubmitWeights(
      _SubmitWeights event, Emitter<LogWeightState> emit) async {
    emit(state.copyWith(requestState: RequestState.loading));
    final result = await updateWorkoutProgressUsecase(ProgressParams(
        subscriptionId: event.subscriptionId,
        weekNumber: event.weekNumber,
        dayNumber: event.dayNumber,
        circuitIndex: event.circuitIndex,
        workoutIndex: event.workoutIndex,
        isCompleted: true,
        sets: state.sets.map((e) => SetParams.fromJson(e)).toList()));
    result.fold((l) {
      emit(state.copyWith(
          requestState: RequestState.error, errorMsg: l.message));
    }, (r) {
      emit(state.copyWith(
          requestState: RequestState.loaded, progressResponse: r));
    });
  }
}
