import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class EmptyTap extends StatelessWidget {
  const EmptyTap({super.key, required this.isSaved});
  final bool isSaved;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 150.w,
            height: 150.w,
            decoration: BoxDecoration(
              color: Color(0xffFE12AC).withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: IconWidget(
              iconConfig: IconConfig(
                padding: EdgeInsets.all(20.w),
                name: isSaved ? AppIcons.bookMarkIcon : AppIcons.downloadIcon,
                color: AppColors.primaryColor,
                width: 65.w,
                height: 65.w,
              ),
            ),
          ),
          Gap(24.h),
          AppText.full(
            title: isSaved
                ? LocaleKeys.you_dont_have_any_saved_workouts_yet
                : LocaleKeys.you_dont_have_any_downloaded_workouts_yet,
            style: AppTextStyle.interBlackW500F24,
            textAlign: TextAlign.center,
          )..modifyStyle(modifiedStyle: TextStyle(fontSize: 18.sp)),
          Gap(24.h),
          AppButton.basic(
            onTap: () {},
            title: LocaleKeys.explore_workouts,
            appButtonConfig: AppButtonConfig(
              backgroundColor: AppColors.black,
              borderRadius: 20.r,
              width: 350.w,
            ),
          )
        ],
      ),
    );
  }
}
