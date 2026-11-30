import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../bloc/preview_program_bloc.dart';

class ProgramDurationBar extends StatelessWidget {
  const ProgramDurationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<PreviewProgramBloc>();
    return Row(
      children: List.generate(2, (index) {
        return ProgramDurationItemBuilder(
          icon: index == 0 ? AppIcons.calendarIcon : AppIcons.timerIcon,
          text: index == 0
              ? "${bloc.state.program?.daysPerWeek} ${tr(LocaleKeys.days_per_week)}"
              : "${LocaleKeys.avg_length}\n${bloc.state.program?.duration}",
        );
      }),
    );
  }
}

class ProgramDurationItemBuilder extends StatelessWidget {
  const ProgramDurationItemBuilder(
      {super.key, required this.icon, required this.text});
  final String text;
  final String icon;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 3.w),
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: AppColors.grey700)),
        alignment: Alignment.center,
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: AppColors.magenta100,
                shape: BoxShape.circle,
              ),
              padding: EdgeInsets.all(8),
              child: IconWidget(iconConfig: IconConfig(name: icon)),
            ),
            Gap(12.w),
            Expanded(
              child: AppText.full(
                title: text,
                style: AppTextStyle.interWhiteW400F17,
                maxLines: 2,
              )..modifyStyle(
                    modifiedStyle: TextStyle(
                  fontSize: 16.sp,
                )),
            ),
          ],
        ),
      ),
    );
  }
}
