import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'workout_conter_event.dart';
part 'workout_conter_state.dart';
part 'workout_conter_bloc.freezed.dart';

@injectable
class WorkoutCounterBloc
    extends Bloc<WorkoutCounterEvent, WorkoutCounterState> {
  WorkoutCounterBloc() : super(const WorkoutCounterState()) {
    on<StartCountdown>(_onStartCountdown);
    on<Tick>(_onTick);
  }

  Future<void> _onStartCountdown(
      StartCountdown event, Emitter<WorkoutCounterState> emit) async {
    await Future.delayed(Duration(seconds: 1));
    if (state.counter > 0) {
      add(const WorkoutCounterEvent.tick());
    } else {
      emit(state.copyWith(isCountdownComplete: true));
    }
  }

  Future<void> _onTick(Tick event, Emitter<WorkoutCounterState> emit) async {
    emit(state.copyWith(counter: state.counter - 1));
    add(const WorkoutCounterEvent.startCountdown());
  }
}
