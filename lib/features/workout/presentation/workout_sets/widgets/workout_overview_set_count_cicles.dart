import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';

class OverviewItemSetsCounts extends StatelessWidget {
  const OverviewItemSetsCounts(
      {super.key, required this.setsCount, required this.state});
  final int setsCount;
  final WrokoutSetState state;
  @override
  Widget build(BuildContext context) {
    switch (state) {
      case WrokoutSetState.done:
        return Container(
          margin: context.locale.languageCode == "en"
              ? EdgeInsets.only(right: 4.w)
              : EdgeInsets.only(left: 4.w),
          alignment: Alignment.center,
          height: 30.h,
          width: 30.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white,
          ),
          child: AppText(
            title: "$setsCount",
            isTranslated: false,
            style: AppTextStyle.interWhiteW500F14,
          )..modifyStyle(modifiedStyle: TextStyle(color: AppColors.green500)),
        );
      case WrokoutSetState.now:
        return Container(
          margin: context.locale.languageCode == "en"
              ? EdgeInsets.only(right: 4.w)
              : EdgeInsets.only(left: 4.w),
          alignment: Alignment.center,
          height: 30.h,
          width: 30.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white),
          ),
          child: AppText(
            title: "$setsCount",
            isTranslated: false,
            style: AppTextStyle.interWhiteW500F14,
          ),
        );
      case WrokoutSetState.pending:
        return Container(
          margin: context.locale.languageCode == "en"
              ? EdgeInsets.only(right: 4.w)
              : EdgeInsets.only(left: 4.w),
          alignment: Alignment.center,
          height: 30.h,
          width: 30.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.grey.withValues(alpha: 0.4)),
          ),
          child: AppText(
            title: "$setsCount",
            isTranslated: false,
            style: AppTextStyle.interWhiteW500F14,
          )..modifyStyle(
              modifiedStyle:
                  TextStyle(color: AppColors.grey.withValues(alpha: 0.4))),
        );
    }
  }
}
