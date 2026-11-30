import 'dart:developer';

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/di/injection.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import '../../../data/models/day-model/day_model.dart';
import '../bloc/workout_conter_bloc.dart';

@RoutePage()
class WorkoutCounterScreen extends StatelessWidget {
  const WorkoutCounterScreen({super.key, required this.day});
  final DayModel day;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocProvider(
        create: (context) => getIt.get<WorkoutCounterBloc>()
          ..add(const WorkoutCounterEvent.startCountdown()),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppText.full(
                  title: LocaleKeys.ready,
                  style: AppTextStyle.poppinsWhiteW800F24)
                ..modifyStyle(
                    modifiedStyle: TextStyle(fontStyle: FontStyle.italic)),
              Gap(30.h),
              BlocConsumer<WorkoutCounterBloc, WorkoutCounterState>(
                listener: (context, state) {
                  if (state.isCountdownComplete) {
                    log("countdown completed ");
                    context.router.replace(WorkoutSetsRoute(day: day));
                  }
                },
                builder: (context, state) {
                  return AppText(
                    title: '${state.counter}',
                    style: AppTextStyle.poppinsWhiteW800F54,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
