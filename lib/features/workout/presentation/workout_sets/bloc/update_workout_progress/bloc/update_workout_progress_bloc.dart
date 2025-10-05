import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'update_workout_progress_event.dart';
part 'update_workout_progress_state.dart';
part 'update_workout_progress_bloc.freezed.dart';

@injectable
class UpdateWorkoutProgressBloc
    extends Bloc<UpdateWorkoutProgressEvent, UpdateWorkoutProgressState> {
  UpdateWorkoutProgressBloc() : super(_Initial()) {
    on<UpdateWorkoutProgressEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
