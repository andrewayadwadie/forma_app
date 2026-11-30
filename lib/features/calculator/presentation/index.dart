import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/router/router.dart';
import '../../../core/shared_widgets/app_button/app_button.dart';
import '../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../core/shared_widgets/text/app_text.dart';
import '../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../core/theme/app_colors.dart';
import '../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

@RoutePage()
class CalcultorScreen extends StatelessWidget {
  const CalcultorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.9, 1.0],
            colors: [
              AppColors.black,
              AppColors.grey500,
            ],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Column(
            children: [
              Gap(MediaQuery.sizeOf(context).height * 0.3),
              IconWidget(
                iconConfig: IconConfig(
                  name: AppIcons.darkLogoIcon,
                ),
              ),
              Gap(24.h),
              AppText.full(
                title: LocaleKeys.welcome_calculator_title,
                style: AppTextStyle.poppinsWhiteW800F24,
                textAlign: TextAlign.center,
              ),
              Gap(12.h),
              AppText.full(
                  title: LocaleKeys.welcome_calculator_desc,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.interDisabledTextColorW400F14),
              Gap(80.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: BoxDecoration(
                        color: Colors.red, shape: BoxShape.circle),
                  ),
                  Gap(10.w),
                  AppText.full(
                      title: LocaleKeys.calculation_warning,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.interDisabledTextColorW800F10),
                ],
              ),
              Gap(24.h),
              AppButton.basic(
                onTap: () {
                  context.router.push(CalcultorStepsRoute());
                },
                title: LocaleKeys.start_calculation,
                appButtonConfig: AppButtonConfig(
                  width: MediaQuery.sizeOf(context).width,
                  backgroundColor: AppColors.buttonPrimaryColor,
                  borderRadius: 20,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
