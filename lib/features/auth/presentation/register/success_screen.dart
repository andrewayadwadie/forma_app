import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/network/token_handler.dart';
import '../../../../core/router/router.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';
import 'package:hero_animation/hero_animation.dart';

import '../shared/stepper_builder.dart';

@RoutePage()
class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Gap(100.h),
          StepperBuilder(activeIndex: 3),
          Gap(50.h),
          SizedBox(
            width: 140.w,
            height: 30.h,
            child: HeroAnimationScene(
              duration: const Duration(minutes: 500),
              child: Hero(
                tag: "logo",
                child: Image.asset(
                  AppImages.darkLogo,
                ),
              ),
            ),
          ),
          Gap(20.h),
          SvgPicture.asset(
            AppImages.congratulations,
            width: 100.w,
            height: 100.w,
          ),
          Gap(20.h),
          AppText(
            title: LocaleKeys.congratulations,
            style: AppTextStyle.interBlackW700F24,
          ),
          AppText.full(
            title: LocaleKeys.congratulations_desc,
            style: AppTextStyle.interBlackW800F14,
            textAlign: TextAlign.center,
          ),
          Gap(20.h),
          AppButton.basic(
            onTap: () async {
              if (await TokenHandler.getUserToken() != null &&
                  context.mounted) {
                context.router.replaceAll([BottomTabsRoute()]);
              }
            },
            title: LocaleKeys.go_home,
          ),
        ],
      ),
    );
  }
}
