import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class HowToTakePhotoAppBarBuilder extends StatelessWidget
    implements PreferredSizeWidget {
  const HowToTakePhotoAppBarBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        child: Row(
          children: [
            Gap(5.w),
            GestureDetector(
              onTap: () {
                context.maybePop();
              },
              child: Container(
                child: Row(
                  children: [
                    RotatedBox(
                      quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
                      child: IconWidget(
                        iconConfig: IconConfig(
                            name: AppIcons.iosArrowBackIcon,
                            width: 15.w,
                            height: 15.w,
                            onTap: () => context.maybePop()),
                      ),
                    ),
                    Gap(3.w),
                    AppText(
                      title: LocaleKeys.back,
                      style: AppTextStyle.interBlueW400F15,
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            GestureDetector(
              onTap: () => context.maybePop(),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xffFFFFFF).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                alignment: Alignment.center,
                width: 67.w,
                height: 35.h,
                child: AppText(
                  title: LocaleKeys.done,
                  style: AppTextStyle.interWhiteW700F14,
                ),
              ),
            ),
            Gap(5.w),
          ],
        ),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(60.h);
}
