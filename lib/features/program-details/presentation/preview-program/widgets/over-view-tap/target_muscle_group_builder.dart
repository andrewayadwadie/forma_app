import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class TargetMuscleGroupBuilder extends StatelessWidget {
  const TargetMuscleGroupBuilder({super.key});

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
            height: 50.h,
            child: ListView.builder(
              itemCount: 3,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.symmetric(horizontal: 6.w),
                  padding:
                      EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: AppColors.grey700,
                      )),
                  child: AppText(
                    title: LocaleKeys.arms,
                    style: AppTextStyle.interBodyTextColorW400F14,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
