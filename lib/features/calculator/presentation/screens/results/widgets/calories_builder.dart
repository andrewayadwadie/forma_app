import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';

class CaloriesBuilder extends StatelessWidget {
  const CaloriesBuilder({super.key, required this.calories});
  final int calories;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.grey600,
        boxShadow: [
          BoxShadow(
            color: Color(0x24000000), // Hexadecimal color with transparency
            offset: Offset(0, 7.24), // Horizontal and vertical offset
            blurRadius: 27.15, // Blur effect
            spreadRadius: 0, // Spread radius
          ),
        ],
        borderRadius: BorderRadius.circular(12.r),
      ),
      width: MediaQuery.sizeOf(context).width,
      padding: EdgeInsets.symmetric(vertical: 15.h),
      child: Column(
        children: [
          AppText(
              title: LocaleKeys.calories,
              style: AppTextStyle.poppinsGrey300W800F14),
          AppText(
            title: calories.toString(),
            style: AppTextStyle.interWhiteW800F36,
          ),
          AppText(
            title: LocaleKeys.cal_per_day,
            style: AppTextStyle.interGrey300W400F14,
          ),
        ],
      ),
    );
  }
}
