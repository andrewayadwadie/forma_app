import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colors.dart';

import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import '../bloc/preview_program_bloc.dart';

class OptionsBar extends StatelessWidget {
  const OptionsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(2, (index) {
          return OptionBarItemBuilder(index: index);
        }),
      ),
    );
  }
}

class OptionBarItemBuilder extends StatelessWidget {
  const OptionBarItemBuilder({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context) {
    return BlocSelector<PreviewProgramBloc, PreviewProgramState, int>(
      selector: (state) {
        return state.activeIndex;
      },
      builder: (context, state) {
        return Expanded(
          child: GestureDetector(
            onTap: () {
              context
                  .read<PreviewProgramBloc>()
                  .add(PreviewProgramEvent.toggleIndex(index));
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8.w),
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.r),
                color: state == index ? AppColors.white : AppColors.tabBarColor,
              ),
              child: AppText(
                title: index == 0 ? LocaleKeys.overview : LocaleKeys.program,
                style: index == state
                    ? AppTextStyle.poppinsBlackW800F14
                    : AppTextStyle.poppinsDisabledTextColor2W500F14,
              ),
            ),
          ),
        );
      },
    );
  }
}
