import 'dart:developer' as dev;
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:forma/features/subscriptions/data/models/subscription-model/supscrition_set.dart';
import '../../../../../subscriptions/data/models/subscription-model/subscription_workout_completed.dart';
import '../../../../data/models/workout-model/workout_set_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/enums/workout_set_state.dart';
import '../../../../../subscriptions/data/models/subscription-model/subscription_model.dart';
import '../../../../data/models/circuit-model/circuit_model.dart';
import '../../../../data/models/day-model/day_model.dart';
import '../../../../data/models/exercise-model/exercise_model.dart';
import '../../../../data/models/workout-model/workout_model.dart';

part 'workout_story_event.dart';
part 'workout_story_state.dart';
part 'workout_story_bloc.freezed.dart';

@injectable
class WorkoutStoryBloc extends Bloc<WorkoutStoryEvent, WorkoutStoryState> {
  WorkoutStoryBloc() : super(WorkoutStoryState()) {
    on<_SetStoriesSetsModels>(_setStoriesSetsModels);
    on<_GetTotalNumberOfSets>(_getTotalNumberOfSets);
    on<_ChangeFinishStatus>(_onChangeFinishStatus);
    on<_ChangeStoryStatus>(_onChangeStoryStatus);
    on<_UpdateSetWeight>(_onUpdateSetWeight);
  }

  void _onUpdateSetWeight(
      _UpdateSetWeight event, Emitter<WorkoutStoryState> emit) {
    //! Create a copy of the current stories list
    final updatedStories = List<SetModel>.from(state.stories);

    //! Update the weight of the specified set
    if (event.index >= 0 && event.index < updatedStories.length) {
      final updatedSet =
          updatedStories[event.index].copyWith(weight: event.weight);
      updatedStories[event.index] = updatedSet;
    }

    //! Emit the updated state with the modified stories list
    emit(state.copyWith(stories: updatedStories));
  }

  void _onChangeStoryStatus(
      _ChangeStoryStatus event, Emitter<WorkoutStoryState> emit) {
    emit(state.copyWith(isPaused: event.isPaused));
  }

  void _onChangeFinishStatus(
      _ChangeFinishStatus event, Emitter<WorkoutStoryState> emit) {
    emit(state.copyWith(isFinish: event.isFinish));
  }

  void _getTotalNumberOfSets(
      _GetTotalNumberOfSets event, Emitter<WorkoutStoryState> emit) {
    int totalNumberOfSets = 0;
    for (CircuitModel circuit in event.day.circuits) {
      for (ExerciseModel exercise in circuit.exerciseList) {
        totalNumberOfSets += exercise.sets.length;
      }
    }
    emit(state.copyWith(totalNumberOfSets: totalNumberOfSets));
  }

  void _setStoriesSetsModels(
      _SetStoriesSetsModels event, Emitter<WorkoutStoryState> emit) {
    final SubscriptionModel subscription = event.subscription;

    //! Check if the subscription has a package
    if (subscription.package == null ||
        subscription.package!.workout!.weeks.isEmpty) {
      dev.log("No workout data available in the subscription.");
      emit(state.copyWith(stories: []));
      return;
    }

    int currentSetIndex = 0;
    final List<SetModel> workoutSetsModels = [];

    //! Loop through weeks in the subscription package
    for (final WeekModel week in subscription.package!.workout!.weeks) {
      final weekNumber = week.number;

      //! Loop through days in the week
      for (final DayModel day in week.days) {
        final int? dayNumber = day.number;
        final String? dayImg = subscription.package!.image;

        //! Loop through circuits in the day
        for (final circuit in day.circuits) {
          final circuitName = circuit.name;
          final circuitLabel = circuit.label;
          final circuitIndex = day.circuits.indexOf(circuit);
          final isNormalSet = circuit.isNormalSet;

          //! If isNormalSet is true, process normally
          if (isNormalSet) {
            //! Loop through exercises in the circuit
            for (final exercise in circuit.exerciseList) {
              final exerciseName = exercise.name;
              final exerciseDescription = exercise.description;
              final exerciseVideoUrl = exercise.video;
              final exerciseIndex = circuit.exerciseList.indexOf(exercise);
              final instructions = List<String>.from(exercise.instructions);
              final restInSeconds = exercise.restInSeconds;

              //! Loop through sets in the exercise
              for (int k = 0; k < exercise.sets.length; k++) {
                final setRepCount = exercise.sets[k];
                currentSetIndex++;

                //! Find the matching completed workout
                final matchedWorkout =
                    subscription.workoutsCompleted?.firstWhere(
                  (completedWorkout) =>
                      completedWorkout.weekNumber == weekNumber &&
                      completedWorkout.dayNumber == dayNumber &&
                      completedWorkout.circuitIndex == circuitIndex &&
                      completedWorkout.workoutIndex == exerciseIndex &&
                      completedWorkout.sets
                              ?.any((set) => set.setNumber == k + 1) ==
                          true,
                  orElse: () => SubscriptionWorkoutCompleted(id: ""),
                );

                //! Get the weight value from the matched workout or default to 0
                final weight = matchedWorkout?.sets
                        ?.firstWhere(
                          (set) => set.setNumber == k + 1,
                          orElse: () => SubscriptionSet(id: ""),
                        )
                        .weight ??
                    0;

                //! Add the workout set
                workoutSetsModels.add(SetModel(
                  id: generateRandomId(),
                  stroyType: StroyType.setType,
                  currentSetIndex: currentSetIndex,
                  setNumber: k + 1,
                  setRepCount: setRepCount,
                  weekNumber: weekNumber,
                  dayNumber: dayNumber,
                  dayImg: dayImg,
                  cuircuitName: circuitName,
                  cuircuitLabel: circuitLabel,
                  cuircuitIndex: circuitIndex,
                  isNormalSet: isNormalSet,
                  exerciseIndex: exerciseIndex,
                  exerciseName: exerciseName,
                  exerciseDescription: exerciseDescription,
                  exerciseVideoUrl: exerciseVideoUrl,
                  instructions: instructions,
                  restInSeconds: restInSeconds,
                  isCompleted: false,
                  weight: weight, //! Use the matched weight or default to 0
                ));

                //! Add the rest set
                workoutSetsModels.add(SetModel(
                  id: generateRandomId(),
                  stroyType: StroyType.restType,
                  currentSetIndex: currentSetIndex,
                  setNumber: k + 1,
                  setRepCount: 0, //! No reps for rest
                  weekNumber: weekNumber,
                  dayNumber: dayNumber,
                  dayImg: dayImg,
                  cuircuitName: circuitName,
                  cuircuitLabel: circuitLabel,
                  cuircuitIndex: circuitIndex,
                  isNormalSet: isNormalSet,
                  exerciseIndex: exerciseIndex,
                  exerciseName: exerciseName,
                  exerciseDescription: "Rest period",
                  exerciseVideoUrl: exerciseVideoUrl, //! No video for rest
                  instructions: [],
                  restInSeconds: restInSeconds,
                  isCompleted: false,
                  weight: 0, //! No weight for rest
                ));
              }
            }
          } else {
            //! If isNormalSet is false, process in a round-robin fashion
            final int setCount = circuit.exerciseList.first.sets.length;

            //! Loop through sets in a round-robin fashion
            for (int setIndex = 0; setIndex < setCount; setIndex++) {
              //! Loop through exercises in the circuit
              for (final exercise in circuit.exerciseList) {
                final setRepCount = exercise.sets[setIndex];
                final exerciseName = exercise.name;
                final exerciseDescription = exercise.description;
                final exerciseVideoUrl = exercise.video;
                final exerciseIndex = circuit.exerciseList.indexOf(exercise);
                final instructions = List<String>.from(exercise.instructions);
                final restInSeconds = exercise.restInSeconds;

                currentSetIndex++;

                //! Find the matching completed workout
                final matchedWorkout =
                    subscription.workoutsCompleted?.firstWhere(
                  (completedWorkout) =>
                      completedWorkout.weekNumber == weekNumber &&
                      completedWorkout.dayNumber == dayNumber &&
                      completedWorkout.circuitIndex == circuitIndex &&
                      completedWorkout.workoutIndex == exerciseIndex &&
                      completedWorkout.sets
                              ?.any((set) => set.setNumber == setIndex + 1) ==
                          true,
                  orElse: () => SubscriptionWorkoutCompleted(id: ""),
                );

                //! Get the weight value from the matched workout or default to 0
                final weight = matchedWorkout?.sets
                        ?.firstWhere(
                          (set) => set.setNumber == setIndex + 1,
                          orElse: () => SubscriptionSet(id: ""),
                        )
                        .weight ??
                    0;

                //! Add the workout set
                workoutSetsModels.add(SetModel(
                  id: generateRandomId(),
                  stroyType: StroyType.setType,
                  currentSetIndex: currentSetIndex,
                  setNumber: setIndex + 1,
                  setRepCount: setRepCount,
                  weekNumber: weekNumber,
                  dayNumber: dayNumber,
                  dayImg: dayImg,
                  cuircuitName: circuitName,
                  cuircuitLabel: circuitLabel,
                  cuircuitIndex: circuitIndex,
                  isNormalSet: isNormalSet,
                  exerciseIndex: exerciseIndex,
                  exerciseName: exerciseName,
                  exerciseDescription: exerciseDescription,
                  exerciseVideoUrl: exerciseVideoUrl,
                  instructions: instructions,
                  restInSeconds: restInSeconds,
                  isCompleted: false,
                  weight: weight, //! Use the matched weight or default to 0
                ));

                //! Add the rest set
                workoutSetsModels.add(SetModel(
                  id: generateRandomId(),
                  stroyType: StroyType.restType,
                  currentSetIndex: currentSetIndex,
                  setNumber: setIndex + 1,
                  setRepCount: 0, //! No reps for rest
                  weekNumber: weekNumber,
                  dayNumber: dayNumber,
                  dayImg: dayImg,
                  cuircuitName: circuitName,
                  cuircuitLabel: circuitLabel,
                  cuircuitIndex: circuitIndex,
                  isNormalSet: isNormalSet,
                  exerciseIndex: exerciseIndex,
                  exerciseName: exerciseName,
                  exerciseDescription: "Rest period",
                  exerciseVideoUrl: exerciseVideoUrl, //! No video for rest
                  instructions: [],
                  restInSeconds: restInSeconds,
                  isCompleted: false,
                  weight: 0, //! No weight for rest
                ));
              }
            }
          }
        }
      }
    }

    //! Log the generated workout sets
    dev.log("workoutSetsModels: $workoutSetsModels");

    //! Emit the updated state with the generated workout sets
    emit(state.copyWith(stories: workoutSetsModels));
  }

  String generateRandomId() {
    const String chars =
        'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    Random random = Random();
    return List.generate(12, (index) => chars[random.nextInt(chars.length)])
        .join();
  }
}
