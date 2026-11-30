import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../generated/translations.g.dart';

import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../bloc/preview_program_bloc.dart';

class WeeksBarBuilder extends StatelessWidget {
  const WeeksBarBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PreviewProgramBloc, PreviewProgramState>(
      builder: (context, state) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          width: double.infinity,
          height: 30.h,
          child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: (state.program?.workout?.weeks.length ?? 0),
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    context
                        .read<PreviewProgramBloc>()
                        .add(PreviewProgramEvent.toggleWeekIndex(index));
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 8.w),
                    padding:
                        EdgeInsets.symmetric(vertical: 4.h, horizontal: 12.w),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: index == state.selectedWeekIndex
                          ? AppColors.white
                          : AppColors.tabBarColor,
                    ),
                    child: AppText(
                      title: "${LocaleKeys.week} ${index + 1}",
                      style: index == state.selectedWeekIndex
                          ? AppTextStyle.interBlackW700F14
                          : AppTextStyle.interDisabledTextColorW400F14,
                    ),
                  ),
                );
              }),
        );
      },
    );
  }
}
