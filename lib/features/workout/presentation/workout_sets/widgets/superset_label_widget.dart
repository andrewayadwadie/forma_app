import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';

class SupersetLabelWidget extends StatelessWidget {
  const SupersetLabelWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      top: -20.h, // Move up by half the height
      end: 125.w,
      start: 125.w,
      child: Container(
        width: 100.w,
        height: 30.h,
        decoration: BoxDecoration(
            color: AppColors.primaryColor,
            borderRadius: BorderRadius.circular(20.r)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            AppText(
              title: LocaleKeys.superset,
              style: AppTextStyle.interBlackW700F14,
            ),
            Icon(Icons.info_outline, color: AppColors.black, size: 20.sp),
          ],
        ),
      ),
    );
  }
}
