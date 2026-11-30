import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';

class CarbLevelsBuilder extends StatelessWidget {
  const CarbLevelsBuilder(
      {super.key, required this.onTab, required this.activeIndex});
  final int activeIndex;
  final Function(int index) onTab;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40.h,
      width: MediaQuery.sizeOf(context).width,
      child: ListView(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        children: List.generate(3, (index) {
          return GestureDetector(
            onTap: () => onTab(index),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(30.r),
              ),
              child: AppText(
                  title: index == 0
                      ? LocaleKeys.moderate_carb
                      : index == 1
                          ? LocaleKeys.high_carb
                          : LocaleKeys.low_carb,
                  style: index != activeIndex
                      ? AppTextStyle.interWhiteW200F14
                      : AppTextStyle.poppinsWhiteW800F14),
            ),
          );
        }),
      ),
    );
  }
}
