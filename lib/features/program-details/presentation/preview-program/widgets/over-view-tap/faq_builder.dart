import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';
import '../../bloc/preview_program_bloc.dart';

class FrequentlyAskedQuestionsBuilder extends StatelessWidget {
  const FrequentlyAskedQuestionsBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          Row(
            children: [
              AppText(
                title: LocaleKeys.faq,
                style: AppTextStyle.poppinsWhiteW600F20,
              )..modifyStyle(
                    modifiedStyle: TextStyle(
                  fontSize: 17.sp,
                )),
            ],
          ),
          Gap(10.h),
          AppText(
            title:
                (context.read<PreviewProgramBloc>().state.program?.faqs ?? "")
                    .trim(),
            style: AppTextStyle.poppinsGrey300W800F14,
          )..modifyStyle(
              modifiedStyle: TextStyle(
                fontWeight: FontWeight.w200,
                fontSize: 12.sp,
                color: AppColors.white.withValues(alpha: 0.4),
              ),
            ),
          //  FaqVideosListBuilder(),
        ],
      ),
    );
  }
}
