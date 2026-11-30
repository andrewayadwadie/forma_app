import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';

import 'workout_overview_set_count_cicles.dart';

class WorkoutOverviewTitle extends StatelessWidget {
  const WorkoutOverviewTitle(
      {super.key,
      required this.title,
      required this.setsCounts,
      required this.states});
  final String title;
  final List<int> setsCounts;
  final List<WrokoutSetState> states;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Gap(5.h),
          AppText(
            title: title,
            isTranslated: false,
            style: AppTextStyle.interWhiteW500F14,
          ),
          Gap(4.h),
          SizedBox(
            width: double.infinity,
            height: 40.h,
            child: setsCounts.isEmpty || states.isEmpty
                ? const SizedBox()
                : ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: setsCounts.length,
                    itemBuilder: (context, index) {
                      return OverviewItemSetsCounts(
                          setsCount: setsCounts[index], state: states[index]);
                    }),
          )
        ],
      ),
    );
  }
}
