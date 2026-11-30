import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'week_day_card_builder.dart';

import '../../../../../workout/data/models/day-model/day_model.dart';
import '../../bloc/preview_program_bloc.dart';

class WeekDaysListBuilder extends StatelessWidget {
  const WeekDaysListBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PreviewProgramBloc, PreviewProgramState>(
      builder: (context, state) {
        List<DayModel> days =
            state.program?.workout?.weeks[state.selectedWeekIndex].days ?? [];
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          child: ListView.builder(
              shrinkWrap: true,
              itemCount: days.length,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return WeekDayCardBuilder(day: days[index]);
              }),
        );
      },
    );
  }
}
