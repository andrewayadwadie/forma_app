import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'over-view-tap/program_duration_bar.dart';
import 'over_view_builder.dart';
import 'package:gap/gap.dart';

import 'over-view-tap/faq_builder.dart';

class OverViewTapBuilder extends StatelessWidget {
  const OverViewTapBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          ProgramDurationBar(),
          Gap(20.h),
          OverViewBuilder(),
          Gap(20.h),
          // TargetMuscleGroupBuilder(),
          // Gap(20.h),
          FrequentlyAskedQuestionsBuilder(),
        ],
      ),
    );
  }
}
