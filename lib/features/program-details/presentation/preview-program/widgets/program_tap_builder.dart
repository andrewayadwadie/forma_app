import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import 'program-tap/week_days_list_builder.dart';
import 'program-tap/weeks_bar_builder.dart';

class ProgramTapBuilder extends StatelessWidget {
  const ProgramTapBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        WeeksBarBuilder(),
        // Gap(20.h),
        // OverViewBuilder(),
        Gap(20.h),
        WeekDaysListBuilder(),
        Gap(20.h),
      ],
    );
  }
}
