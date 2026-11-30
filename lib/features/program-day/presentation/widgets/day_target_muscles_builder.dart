import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class DayTargetMuscleGroupBuilder extends StatelessWidget {
  const DayTargetMuscleGroupBuilder({super.key, required this.targetedMuscles});
  final List<String> targetedMuscles;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            title: LocaleKeys.target_muscles,
            style: AppTextStyle.poppinsWhiteW600F20,
          ),
          Gap(10.h),
          SizedBox(
            width: double.infinity,
            height: 40.h,
            child: ListView.builder(
              itemCount: targetedMuscles.length,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                String item = targetedMuscles[index];
                return Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.symmetric(horizontal: 6.w),
                  padding:
                      EdgeInsets.symmetric(vertical: 4.h, horizontal: 12.w),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: AppColors.grey700,
                      )),
                  child: AppText(
                    title: item,
                    style: AppTextStyle.interWhiteW400F17,
                  )..modifyStyle(
                        modifiedStyle: TextStyle(
                      fontSize: 16.sp,
                    )),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
