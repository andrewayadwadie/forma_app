import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';

class UnlockForFullAccess extends StatelessWidget {
  const UnlockForFullAccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300.h,
      width: MediaQuery.sizeOf(context).width,
      decoration: BoxDecoration(
        image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage(
              AppImages.blurBackgroundImage,
            )),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.buttonPrimaryColor.withValues(alpha: 0.3),
            ),
            width: 60.w,
            height: 60.w,
            alignment: Alignment.center,
            child: IconWidget(
              iconConfig: IconConfig(name: AppIcons.lockIcon),
            ),
          ),
          Gap(15.h),
          AppText.full(
            title: LocaleKeys.unlock_all_program_videos.tr(),
            style: AppTextStyle.poppinsBlackW800F20,
            textAlign: TextAlign.center,
          ),
          Gap(10.h),
          AppButton.basic(
            onTap: () {},
            title: LocaleKeys.get_full_access.tr(),
            appButtonConfig: AppButtonConfig(
              borderRadius: 30.r,
              width: 150.w,
              backgroundColor: AppColors.buttonPrimaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
