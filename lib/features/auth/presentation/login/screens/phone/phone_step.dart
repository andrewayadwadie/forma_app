import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/enums/request_state.dart';
import '../../../../../../core/helpers/app_validatior.dart';
import '../../../../../../core/router/router.dart';
import '../../../shared/phone_entry.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hero_animation/hero_animation.dart';

import '../../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../../core/shared_widgets/app_toast.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';
import '../../bloc/login_bloc.dart';
import '../../enums/verification_fields.dart';

@RoutePage()
class PhoneStepScreen extends StatelessWidget {
  const PhoneStepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(50.h),
        SizedBox(
          width: 180.w,
          height: 32.h,
          child: HeroAnimationScene(
            duration: const Duration(minutes: 500),
            child: Hero(
              tag: "logo",
              child: SvgPicture.asset(
                AppIcons.textLogo,
              ),
            ),
          ),
        ),
        Gap(10.h),
        AppText(
          title: tr(LocaleKeys.welcome_back_desc),
          style: AppTextStyle.interBlackW600F20,
        ),
        Gap(50.h),
        PhoneEntry(
          onChanged: (value) {
            if (value != null) {
              context.read<LoginBloc>().add(LoginEvent.updateFields(
                  VerificationFields.phoneNumber, value));
            }
          },
        ),
        Gap(20.h),
        AppButton.basic(
          loading: context.watch<LoginBloc>().state.requestState ==
              RequestState.loading,
          onTap: () async {
            String? errorMsg = await AppValidatior.isVaildPhoneNumber(
                context.read<LoginBloc>().state.phoneNumber);
            if (!context.mounted) return;
            if (errorMsg != null) {
              AppToast.showErrorToast(context, errorMsg);
            } else {
              context.read<LoginBloc>().add(LoginEvent.started());
            }
          },
          title: LocaleKeys.continuee,
          appButtonConfig: AppButtonConfig(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.symmetric(horizontal: 20.w),
          ),
        ),
        Gap(20.h),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: tr(LocaleKeys.join_forma),
                style: GoogleFonts.inter(
                    color: AppColors.black,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400),
              ),
              TextSpan(
                text: " ${tr(LocaleKeys.register_now)}",
                recognizer: TapGestureRecognizer()
                  ..onTap = () {
                    context.router.push(RegisterRoute());
                  },
                style: GoogleFonts.inter(
                    color: AppColors.primaryColor,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
