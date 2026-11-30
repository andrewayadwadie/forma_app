import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colors.dart';
import 'package:gap/gap.dart';

import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import '../bloc/unsubscribe_program_bloc.dart';

class FaqBuilder extends StatelessWidget {
  const FaqBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<UnsubscribeProgramBloc, UnsubscribeProgramState,
        String?>(
      selector: (state) {
        return state.programDetails?.faqs;
      },
      builder: (context, state) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              AppText(
                title: LocaleKeys.workout_split,
                style: AppTextStyle.poppinsWhiteW600F20,
              ),
              Gap(10.h),
              AppText(
                title: (state ?? "").trim(),
                style: AppTextStyle.poppinsGrey300W800F14,
              )..modifyStyle(
                  modifiedStyle: TextStyle(
                    fontWeight: FontWeight.w200,
                    fontSize: 12.sp,
                    color: AppColors.white.withValues(alpha: 0.4),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class DayBuilder extends StatelessWidget {
  const DayBuilder({super.key, required this.program, required this.title});
  final String title;
  final String program;
  @override
  Widget build(BuildContext context) {
    return AppText(
      title: "$title: $program",
      style: AppTextStyle.poppinsGrey300W800F14,
    )..modifyStyle(
        modifiedStyle: TextStyle(
          fontWeight: FontWeight.w200,
          fontSize: 12.sp,
          color: AppColors.white.withValues(alpha: 0.4),
        ),
      );
  }
}
