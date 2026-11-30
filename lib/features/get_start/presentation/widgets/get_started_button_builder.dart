// ignore_for_file: unused_element

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/terms_and_conditions_text_builder.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/router/router.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';

class GetStartedButtonBuilder extends StatelessWidget {
  const GetStartedButtonBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromRGBO(0, 0, 0, 0),
              const Color(0xFF000000),
            ],
            stops: [0.1, 0.845],
          ),
        ),
        height: 520.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            Spacer(flex: 5),
            AppButton.outline(
              title: LocaleKeys.login,
              onTap: () => context.router.push(const LoginRoute()),
              //_showModalBottomSheet(context),
              appButtonConfig: AppButtonConfig(
                borderRadius: 60.r,
                width: 345.w,
              ),
            ),
            Gap(10.h),
            AppButton.outline(
              title: LocaleKeys.create_account,
              onTap: () {
                context.router.push(const RegisterRoute());
              },
              appButtonConfig: AppButtonConfig(
                borderRadius: 60.r,
                width: 345.w,
              ),
            ),
            Spacer(flex: 3),
            TermsAndConditionsTextBuilder(),
            Gap(20.h),
          ],
        ),
      ),
    );
  }
}

_showModalBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    enableDrag: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return AnimatedPadding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: Container(
          width: MediaQuery.sizeOf(context).width,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                spreadRadius: 5,
                blurRadius: 10,
                offset: const Offset(0, -3), // changes position of shadow
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(height: 40.h),
              AppText(
                title: LocaleKeys.login_with,
                style: AppTextStyle.poppinsBlackW600F20,
              ),
              Gap(20.h),
              AppButton.outline(
                title: LocaleKeys.mobile_number,
                onTap: () {
                  // context.router.push(LoginRoute(loginByNumber: true));
                },
                appButtonConfig: AppButtonConfig(
                  width: 345.w,
                  backgroundColor: AppColors.white,
                  textStyle: AppTextStyle.interPrimaryW800F16,
                  border: BorderSide(color: AppColors.primaryColor, width: 2),
                ),
              ),
              Gap(15.h),
              AppButton.outline(
                title: LocaleKeys.email,
                onTap: () {
                  //context.router.push(LoginRoute(loginByNumber: false));
                },
                appButtonConfig: AppButtonConfig(
                  width: 345.w,
                  backgroundColor: AppColors.white,
                  textStyle: AppTextStyle.interPrimaryW800F16,
                  border: BorderSide(color: AppColors.primaryColor, width: 2),
                ),
              ),
              SizedBox(height: 60.h),
            ],
          ),
        ),
      );
    },
  );
}
