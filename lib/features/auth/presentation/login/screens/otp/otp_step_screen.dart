import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/enums/request_state.dart';
import '../../../../../../core/theme/app_colors.dart';
import 'widgets/error_builder.dart';
import 'widgets/otp_fields_builder.dart';
import 'widgets/phone_number_builder.dart';
import 'widgets/resend_code_button_builder.dart';
import 'widgets/time_left_to_resend.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../generated/translations.g.dart';
import '../../bloc/login_bloc.dart';
import '../../index.dart';

@RoutePage()
class OtpStepScreen extends StatefulWidget {
  const OtpStepScreen({super.key});

  @override
  State<OtpStepScreen> createState() => _OtpStepScreenState();
}

class _OtpStepScreenState extends State<OtpStepScreen> {
  @override
  void initState() {
    context.read<LoginBloc>().add(LoginEvent.resetState());
    super.initState();
  }

  @override
/*************  ✨ Codeium Command ⭐  *************/
  /// Build the OTP step screen
  ///
  /// This screen is used to enter the verification code sent to the user's phone number.
  /// It displays the phone number, an error message if the code is invalid, a text field
  /// to enter the code, a button to resend the code, and a timer displaying the time
  /// left to resend the code. The button is disabled if the code is invalid or if the
  /// request is in progress.
  /// ****  d0834704-0aaa-4c63-bcb4-7c2e8f13dcd1  ******
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, r) async {
        loginTabsRouter?.setActiveIndex(0);
      },
      child: Column(
        children: [
          Gap(50.h),
          SvgPicture.asset(AppImages.otp),
          Gap(10.h),
          AppText(
            title: tr(LocaleKeys.please_enter_code_sent_to),
            style: AppTextStyle.interBlackW800F24,
          ),
          PhoneNumberBuilder(),
          Gap(20.h),
          ErrorBuilder(),
          OtpFieldsBuilder(),
          Gap(20.h),
          AppButton.basic(
            loading: context.watch<LoginBloc>().state.requestState ==
                RequestState.loading,
            onTap: () {
              context.read<LoginBloc>().add(LoginEvent.login());
            },
            title: LocaleKeys.done,
            enabled: enableButton(context),
            appButtonConfig: AppButtonConfig(
              width: MediaQuery.of(context).size.width,
              margin: EdgeInsets.symmetric(horizontal: 20.w),
              backgroundColor: AppColors.buttonPrimary,
            ),
          ),
          Gap(20.h),
          TimeLeftToResend(),
          ResendCodeButtonBuilder(),
        ],
      ),
    );
  }

  bool enableButton(BuildContext context) {
    LoginState state = context.watch<LoginBloc>().state;
    return (state.verificationCode != null &&
        state.verificationCode!.isNotEmpty &&
        state.verificationCode!.trim().length == 6);
  }
}
