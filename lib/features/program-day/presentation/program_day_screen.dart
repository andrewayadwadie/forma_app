import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/router/router.dart';
import '../../../core/shared_widgets/app_button/app_button.dart';
import '../../../core/shared_widgets/text/app_text.dart';
import '../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'widgets/day_target_muscles_builder.dart';
import '../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../core/theme/app_colors.dart';
import '../../workout/data/models/day-model/day_model.dart';
import 'widgets/day_circuts_list_builder.dart';
import 'widgets/notes_list_builder.dart';
import 'widgets/overview_builder.dart';
import 'widgets/program_day_header_builder.dart';

@RoutePage()
class ProgramDayScreen extends StatefulWidget {
  const ProgramDayScreen({super.key, required this.day});
  final DayModel day;
  @override
  State<ProgramDayScreen> createState() => _ProgramDayScreenState();
}

class _ProgramDayScreenState extends State<ProgramDayScreen> {
  bool _isDownloalding = false;
  double progress = 0.0;
  onProgress(int received, int total) {
    setState(() {
      _isDownloalding = received != total;
      progress = received / total;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (_isDownloalding)
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30.w, vertical: 5.h),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: Colors.grey[300],
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(20.r),
              ),
            ),
          AppButton.basic(
            appButtonConfig: AppButtonConfig(
              width: MediaQuery.sizeOf(context).width,
              borderRadius: 20.r,
              margin: EdgeInsets.symmetric(horizontal: 20.w),
            ),
            onTap: () {
              //TODO: Start Workout Module Here
              context.router.push(WorkoutCounterRoute(day: widget.day));
            },
            title:
                "${tr(LocaleKeys.start)} ${tr(LocaleKeys.day)} ${widget.day.number}",
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProgramDayHeaderBuilder(
              day: widget.day,
              onProgress: onProgress,
            ),
            Container(
              width: MediaQuery.sizeOf(context).width,
              height: 35.h,
              margin: EdgeInsets.only(bottom: 10.h),
              color: Color(0xFFFE12AC).withValues(alpha: 0.1),
              alignment: Alignment.center,
              child: AppText(
                  title:
                      "${widget.day.numberOfSets} sets | ${widget.day.exerciselength} exercise",
                  style: AppTextStyle.interTitleTextColorW500F14),
            ),
            OverViewBuilder(overview: widget.day.overview ?? ''),
            Gap(10.h),
            DayTargetMuscleGroupBuilder(
                targetedMuscles: widget.day.targetedMuscles),
            Gap(10.h),
            NotesListBuilder(notes: widget.day.notes),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20.w),
              child: AppText(
                  title: LocaleKeys.circuits,
                  style: AppTextStyle.interWhiteW700F18),
            ),
            Gap(15.h),
            DayCircutsListBuilder(circuits: widget.day.circuits),
            Gap(100.h),
          ],
        ),
      ),
    );
  }
}
