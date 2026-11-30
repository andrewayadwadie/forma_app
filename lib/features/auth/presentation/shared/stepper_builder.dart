import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';

class StepperBuilder extends StatelessWidget {
  const StepperBuilder({super.key, required this.activeIndex});
  final int activeIndex;

  Color getColor(int index) {
    if (index == activeIndex) {
      return AppColors.primaryColor;
    } else {
      return AppColors.dimGrey;
    }
  }

  AppTextStyle getTitleStyle(int index) {
    if (index == activeIndex) {
      return AppTextStyle.poppinsPrimaryW800F10;
    } else {
      return AppTextStyle.poppinsDimGrayW500F10;
    }
  }

  AppTextStyle getStepStyle(int index) {
    if (index == activeIndex) {
      return AppTextStyle.poppinsPrimaryW400F8;
    } else {
      return AppTextStyle.poppinsDimGrayW400F8;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        top: 60.h,
        bottom: 10.h,
      ),
      child: Stack(
        children: [
          SizedBox(
            width: 200.w,
            height: 80.h,
          ),
          Center(child: SvgPicture.asset(AppImages.stepper)),
          PositionedDirectional(
              start: MediaQuery.sizeOf(context).width * 0.24,
              top: 40.h,
              child: Container(
                width: 65.w,
                alignment: Alignment.center,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText.full(
                      title: LocaleKeys.step_one,
                      style: getStepStyle(1),
                    ),
                    AppText.full(
                      title: LocaleKeys.phone_OTP,
                      style: getTitleStyle(1),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )),
          PositionedDirectional(
              start: MediaQuery.sizeOf(context).width * 0.42,
              top: 40.h,
              child: Container(
                width: 65.w,
                alignment: Alignment.center,
                child: Column(
                  children: [
                    AppText(
                      title: LocaleKeys.stewp_two,
                      style: getStepStyle(2),
                    ),
                    AppText(
                      title: LocaleKeys.email,
                      style: getTitleStyle(2),
                    ),
                  ],
                ),
              )),
          PositionedDirectional(
              start: MediaQuery.sizeOf(context).width * 0.6,
              top: 40.h,
              child: Container(
                width: 65.w,
                alignment: Alignment.center,
                child: Column(
                  children: [
                    AppText(
                      title: LocaleKeys.step_three,
                      style: getStepStyle(3),
                    ),
                    AppText(
                      title: LocaleKeys.done,
                      style: getTitleStyle(3),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
