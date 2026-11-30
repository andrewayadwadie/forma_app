import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/router.dart';
import '../../../profile/presentation/profile/bloc/profile_bloc.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/enums/request_state.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_toast.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';
import '../../../subscriptions/presentation/bloc/subscriptions_bloc.dart';
import 'bloc/login_bloc.dart';

TabsRouter? loginTabsRouter;

@RoutePage()
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: BlocProvider(
      create: (context) => getIt.get<LoginBloc>(),
      child: BlocConsumer<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state.requestState == RequestState.error &&
              state.errorMsg != null) {
            AppToast.showErrorToast(context, state.errorMsg!);
            context.read<LoginBloc>().add(LoginEvent.resetState());
          } else if (state.requestState == RequestState.loaded &&
              state.verifyId != null &&
              state.user == null) {
            loginTabsRouter?.setActiveIndex(1);
          } else if (state.requestState == RequestState.loaded &&
              state.user != null) {
            context.read<ProfileBloc>().add(ProfileEvent.started());

            context.read<SubscriptionsBloc>().add(SubscriptionsEvent.started());
            context.router.replace(BottomTabsRoute());
          }
        },
        builder: (context, state) {
          return AutoTabsRouter(
            routes: [
              PhoneStepRoute(),
              OtpStepRoute(),
            ],
            transitionBuilder: (context, child, animation) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            builder: (ctx, child) {
              loginTabsRouter = ctx.tabsRouter;
              return SafeArea(
                child: Scaffold(
                  appBar: AppBar(
                    centerTitle: true,
                    leadingWidth: 75.w,
                    leading: Visibility(
                      visible: loginTabsRouter?.activeIndex == 1,
                      child: AppButton.icon(
                        iconConfig: IconConfig(
                          name: AppIcons.iosArrowBackIcon,
                          quarterTurns:
                              context.locale.languageCode == "ar" ? 2 : 0,
                        ),
                        appButtonConfig: AppButtonConfig(
                            padding: EdgeInsets.zero,
                            backgroundColor: AppColors.white,
                            elevation: 0,
                            width: 75.w,
                            margin: EdgeInsetsDirectional.only(start: 10.w),
                            textStyle: AppTextStyle.interBlueW400F15),
                        title: tr(LocaleKeys.back),
                        onTap: () {
                          loginTabsRouter?.setActiveIndex(0);
                        },
                      ),
                    ),
                    automaticallyImplyLeading: false,
                    title: Column(
                      children: [
                        AppText(
                          title: loginTabsRouter?.activeIndex == 1
                              ? "OTP"
                              : LocaleKeys.login,
                          style: AppTextStyle.poppinsBlackW500F17,
                        ),
                        Gap(5.h),
                        Visibility(
                          visible: loginTabsRouter?.activeIndex == 0,
                          child: AppText(
                            title: LocaleKeys.get_started_for_free,
                            style: AppTextStyle.poppinsBlackW400F10,
                          )..modifyStyle(
                              modifiedStyle: TextStyle(
                                color: AppColors.black.withValues(alpha: 0.5),
                                fontSize: 12.sp,
                              ),
                            ),
                        ),
                      ],
                    ),
                  ),
                  resizeToAvoidBottomInset: false,
                  body: child,
                ),
              );
            },
          );
        },
      ),
    ));
  }
}
