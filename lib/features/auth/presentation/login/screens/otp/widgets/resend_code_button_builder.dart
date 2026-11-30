import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../../core/constants/app_icons.dart';
import '../../../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../generated/translations.g.dart';

import '../../../bloc/login_bloc.dart';

class ResendCodeButtonBuilder extends StatelessWidget {
  const ResendCodeButtonBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: context.watch<LoginBloc>().state.seconds == 0,
      child: AppButton.icon(
        onTap: () {
          context.read<LoginBloc>().add(LoginEvent.resendCode());
        },
        title: LocaleKeys.resend_code,
        iconConfig: IconConfig(name: AppIcons.watchLaterIcon),
        appButtonConfig: AppButtonConfig(
          backgroundColor: AppColors.white,
          elevation: 0,
          textStyle: AppTextStyle.interPrimaryW700F16,
        ),
      ),
    );
  }
}
