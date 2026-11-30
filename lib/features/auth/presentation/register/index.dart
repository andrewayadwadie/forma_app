import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/router/router.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../core/shared_widgets/app_text_form_field.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'bloc/register_bloc.dart';
import '../shared/auth_header.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/enums/request_state.dart';
import '../../../../core/shared_widgets/app_toast.dart';
import '../../../../core/theme/app_colors.dart';
import '../shared/phone_entry.dart';
import '../shared/stepper_builder.dart';
import 'enums/register_feilds.dart';

@RoutePage()
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final FocusNode _fullNameNode = FocusNode();
  final FocusNode _emailNode = FocusNode();
  final FocusNode _passwordNode = FocusNode();
  final FocusNode _confirmNode = FocusNode();
  final FocusNode _refrerralCodeNode = FocusNode();

  @override
  void dispose() {
    _fullNameNode.dispose();
    _emailNode.dispose();
    _passwordNode.dispose();
    _confirmNode.dispose();
    _refrerralCodeNode.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _fullNameNode.requestFocus();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<RegisterBloc>(),
      child: BlocListener<RegisterBloc, RegisterState>(
        listener: (context, state) {
          if (state.requestState == RequestState.error &&
              state.errorMsg != null) {
            AppToast.showErrorToast(context, state.errorMsg!);
            context.read<RegisterBloc>().add(RegisterEvent.resetErrorState());
          } else if (state.requestState == RequestState.loaded &&
              state.user != null) {
            context.router.replace(SuccessRoute());
          }
        },
        child: BlocBuilder<RegisterBloc, RegisterState>(
          builder: (context, state) {
            return Scaffold(
              resizeToAvoidBottomInset: true,
              appBar: AuthHeader(
                showLogo: true,
                bottom: PreferredSize(
                    preferredSize: Size.fromHeight(120.h),
                    child: StepperBuilder(activeIndex: 2)),
                title: AppText(
                    title: LocaleKeys.create_account,
                    style: AppTextStyle.interBlackW700F16),
              ),
              body: ListView(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                children: [
                  AppTextFormField(
                    hintText: LocaleKeys.enter_full_name,
                    labelText: LocaleKeys.full_name,
                    onFieldSubmitted: (value) {
                      _emailNode.requestFocus();
                    },
                    onChanged: (value) {
                      context.read<RegisterBloc>().add(
                          RegisterEvent.updateFields(
                              RegisterFields.fullName, value));
                    },
                  ),
                  Gap(16.h),
                  PhoneEntry(
                    margin: EdgeInsets.zero,
                    onChanged: (value) {
                      if (value != null) {
                        context.read<RegisterBloc>().add(
                            RegisterEvent.updateFields(
                                RegisterFields.phoneNumber, value));
                      }
                    },
                  ),
                  Gap(16.h),
                  AppTextFormField(
                    hintText: LocaleKeys.enter_email,
                    labelText: LocaleKeys.email,
                    keyboard: TextInputType.emailAddress,
                    node: _emailNode,
                    onChanged: (value) {
                      context.read<RegisterBloc>().add(
                          RegisterEvent.updateFields(
                              RegisterFields.email, value));
                    },
                    onFieldSubmitted: (value) {
                      _passwordNode.requestFocus();
                    },
                  ),
                  Gap(16.h),
                  AppTextFormField(
                    hintText: LocaleKeys.create_password,
                    labelText: LocaleKeys.password,
                    obscure: !state.isPasswordVisible,
                    node: _passwordNode,
                    onChanged: (value) {
                      context.read<RegisterBloc>().add(
                          RegisterEvent.updateFields(
                              RegisterFields.password, value));
                    },
                    onFieldSubmitted: (value) {
                      _confirmNode.requestFocus();
                    },
                    suffixIcon: IconWidget(
                      iconConfig: IconConfig(
                        name: AppIcons.removeRedEyeIcon,
                        width: 24.w,
                        height: 24.w,
                        padding: EdgeInsets.all(10),
                        onTap: () {
                          context
                              .read<RegisterBloc>()
                              .add(RegisterEvent.toggleVisiblePassword());
                        },
                      ),
                    ),
                  ),
                  Gap(16.h),
                  AppTextFormField(
                    hintText: LocaleKeys.confirm_password,
                    labelText: LocaleKeys.confirm_password,
                    obscure: !state.isConfirmPasswordVisible,
                    node: _confirmNode,
                    onChanged: (value) {
                      context.read<RegisterBloc>().add(
                          RegisterEvent.updateFields(
                              RegisterFields.confirmPassword, value));
                    },
                    onFieldSubmitted: (value) {
                      _refrerralCodeNode.requestFocus();
                    },
                    suffixIcon: IconWidget(
                      iconConfig: IconConfig(
                        name: AppIcons.removeRedEyeIcon,
                        width: 24.w,
                        height: 24.w,
                        padding: EdgeInsets.all(10),
                        onTap: () {
                          context.read<RegisterBloc>().add(
                              RegisterEvent.toggleConfirmVisiblePassword());
                        },
                      ),
                    ),
                  ),
                  Gap(16.h),
                  AppTextFormField(
                    hintText: LocaleKeys.referral_code,
                    labelText: LocaleKeys.referral_code,
                    node: _refrerralCodeNode,
                    onChanged: (value) {
                      context.read<RegisterBloc>().add(
                          RegisterEvent.updateFields(
                              RegisterFields.referralCode, value));
                    },
                  ),
                  Gap(16.h),
                  Row(
                    children: [
                      SizedBox(
                        width: 280.w,
                        child: AppText(
                          title: LocaleKeys.dont_send_message,
                          style: AppTextStyle.interBlackW400F14,
                        ),
                      ),
                      Spacer(),
                      Switch.adaptive(
                        value: state.receivemarketingMessages,
                        activeTrackColor: AppColors.primaryColor,
                        inactiveTrackColor:
                            AppColors.grey500.withValues(alpha: 0.4),
                        thumbColor: WidgetStateProperty.all(Colors.white),
                        onChanged: (value) {
                          context.read<RegisterBloc>().add(
                              RegisterEvent.toggleReceivemarketingMessages());
                        },
                      )
                    ],
                  )
                ],
              ),
              bottomNavigationBar: AppButton.basic(
                loading: state.requestState == RequestState.loading,
                title: LocaleKeys.continuee,
                appButtonConfig: AppButtonConfig(
                  width: MediaQuery.of(context).size.width,
                  margin: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 30.h,
                  ),
                  backgroundColor: AppColors.primaryColor,
                ),
                onTap: () async {
                  String? errorMsg =
                      await context.read<RegisterBloc>().vaildate();
                  if (!context.mounted) return;
                  if (errorMsg == null) {
                    context.read<RegisterBloc>().add(RegisterEvent.register());
                    //  context.router.replace(SuccessRoute());
                  } else {
                    AppToast.showErrorToast(context, errorMsg);
                  }
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
