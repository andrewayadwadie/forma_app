import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/enums/request_state.dart';
import '../../../../../../core/enums/workout_set_state.dart';
import '../../../../../subscriptions/data/models/subscription-model/subscription_workout_completed.dart';
import '../../../../../subscriptions/data/models/subscription-model/supscrition_set.dart';
import '../../../../data/models/progress/progress_response_model.dart';
import '../../../../domain/usecase/update_workout_progress_usecase.dart';

part 'overview_event.dart';
part 'overview_state.dart';
part 'overview_bloc.freezed.dart';

@injectable
class OverviewBloc extends Bloc<OverviewEvent, OverviewState> {
  final UpdateWorkoutProgressUsecase updateWorkoutProgressUsecase;
  OverviewBloc(this.updateWorkoutProgressUsecase)
      : super(const OverviewState()) {
    on<_CalculateStates>(_onCalculateStates);
    on<_UpdateStateByIndex>(_onUpdateStateByIndex);
    on<_SubmitWeights>(_onSubmitWeights);
  }
  void _onCalculateStates(_CalculateStates event, Emitter<OverviewState> emit) {
    // Create a map to store states and weights for each circuit and exercise
    final Map<String, List<WrokoutSetState>> allStates = {};
    final Map<String, List<int>> allWeights = {};

    // Process all exercises in all circuits
    for (int circuitIndex = 0;
        circuitIndex < event.totalCircuits;
        circuitIndex++) {
      for (int exerciseIndex = 0;
          exerciseIndex < event.exercisesPerCircuit[circuitIndex];
          exerciseIndex++) {
        final String key = '${circuitIndex}_$exerciseIndex';
        final List<WrokoutSetState> states = [];
        final List<int> weights = [];

        // Get the set length for this specific exercise
        final int setsLength = event.setsLengths[key] ?? 0;

        // Process each set in the exercise
        for (int i = 0; i < setsLength; i++) {
          SubscriptionWorkoutCompleted matchedWorkout =
              event.subscriptionWorkoutCompleted.firstWhere(
            (completedWorkout) =>
                completedWorkout.weekNumber == event.weekNumber &&
                completedWorkout.dayNumber == event.dayNumber &&
                completedWorkout.circuitIndex == circuitIndex &&
                completedWorkout.workoutIndex == exerciseIndex &&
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

        // Store the states and weights for this exercise
        allStates[key] = states;
        allWeights[key] = weights;
      }
    }

    // Mark the current exercise as active if needed
    final String currentKey =
        '${event.currentStoryCuirctIndex}_${event.currentStoryExerciseIndex}';
    if (event.currentStorySetIndex < (allStates[currentKey]?.length ?? 0)) {
      allStates[currentKey]![event.currentStorySetIndex] = WrokoutSetState.now;
    }

    emit(state.copyWith(
      allStates: allStates,
      allWeights: allWeights,
      // Keep the original button logic
      isButtonActive: allWeights.values
          .any((weights) => weights.any((weight) => weight > 0)),
    ));
  }

  void _onUpdateStateByIndex(
      _UpdateStateByIndex event, Emitter<OverviewState> emit) {
    final key = '${event.circuitIndex}_${event.exerciseIndex}';

    // Copy the current maps
    final updatedAllWeights = Map<String, List<int>>.from(state.allWeights);
    final updatedAllStates =
        Map<String, List<WrokoutSetState>>.from(state.allStates);

    // Check if the key exists
    if (updatedAllWeights.containsKey(key) &&
        updatedAllStates.containsKey(key)) {
      // Update the weights for this specific exercise
      final weights = List<int>.from(updatedAllWeights[key] ?? []);
      if (event.index < weights.length) {
        weights[event.index] = event.weight;
        updatedAllWeights[key] = weights;
      }

      // Update the states for this specific exercise
      final states = List<WrokoutSetState>.from(updatedAllStates[key] ?? []);
      if (event.index < states.length) {
        states[event.index] =
            event.weight > 0 ? WrokoutSetState.done : WrokoutSetState.pending;
        updatedAllStates[key] = states;
      }
    }

    emit(state.copyWith(
      allWeights: updatedAllWeights,
      allStates: updatedAllStates,
      isButtonActive: updatedAllWeights.values
          .any((weights) => weights.any((weight) => weight > 0)),
    ));
  }

  void _onSubmitWeights(
      _SubmitWeights event, Emitter<OverviewState> emit) async {
    emit(state.copyWith(requestState: RequestState.loading));
    final result = await updateWorkoutProgressUsecase(ProgressParams(
        subscriptionId: event.subscriptionId,
        weekNumber: event.weekNumber,
        dayNumber: event.dayNumber,
        circuitIndex: event.circuitIndex,
        workoutIndex: event.workoutIndex,
        isCompleted: true,
        sets: [
          SetParams(
            setNumber: event.setNumber,
            weight: event.weight,
            reps: event.reps,
          ),
        ]));

    result.fold((l) {
      log("Error: ${l.message}");
      emit(state.copyWith(
          requestState: RequestState.error, errorMsg: l.message));
    }, (r) {
      log("Success: ${r.message}");
      emit(state.copyWith(
          requestState: RequestState.loaded, progressResponse: r));
    });
  }
}
