import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_story_presenter/flutter_story_presenter.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../data/models/workout-model/workout_set_model.dart';

part 'switch_event.dart';
part 'switch_state.dart';
part 'switch_bloc.freezed.dart';

@injectable
class SwitchBloc extends Bloc<SwitchEvent, SwitchState> {
  SwitchBloc() : super(const _SwitchState()) {
    on<_SwitchToWorkout>(_onSwitchToWorkout);
    on<_GoToSetIndex>(_onGoToSetIndex);
  }

  Future<void> _onSwitchToWorkout(
      _SwitchToWorkout event, Emitter<SwitchState> emit) async {
    emit(state.copyWith(workoutIndex: event.workoutIndex));
  }

  Future<void> _onGoToSetIndex(
      _GoToSetIndex event, Emitter<SwitchState> emit) async {
    try {
      // Find the index of the matching item in workoutSetsModels
      final itemIndex = event.workoutSetsModels.indexWhere((setModel) =>
          setModel.dayNumber == event.dayNumber &&
          setModel.weekNumber == event.weekNumber &&
          setModel.cuircuitIndex == event.circuitIndex &&
          setModel.exerciseIndex == state.workoutIndex + 1);

      // If a matching item is found, jump to the index
      if (itemIndex != -1) {
        Navigator.pop(event.switchContext);
        Navigator.pop(event.logContext);
        event.storyController?.jumpTo(itemIndex);
      } else {
        // Log or handle the case where no matching item is found
        debugPrint("No matching set found in workoutSetsModels.");
      }
    } catch (e) {
      // Handle any errors that occur during the process
      debugPrint("Error in _onGoToSetIndex: $e");
    }
  }
}
