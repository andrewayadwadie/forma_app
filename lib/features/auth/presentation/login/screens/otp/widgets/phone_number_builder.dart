import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../../../../core/constants/app_icons.dart';
import '../../../../../../../core/extentions/string_extensions.dart';
import '../../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../../core/theme/app_colors.dart';
import 'package:gap/gap.dart';

import '../../../bloc/login_bloc.dart';

class PhoneNumberBuilder extends StatelessWidget {
  const PhoneNumberBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        return Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(AppIcons.egyflagIcon),
              Gap(5.w),
              AppText(title: "+20", style: AppTextStyle.interBlackW400F14)
                ..modifyStyle(
                  modifiedStyle: TextStyle(
                    color: AppColors.black.withValues(alpha: 0.8),
                  ),
                ),
              Gap(5.w),
              AppText(
                  title: state.phoneNumber?.obfuscatePhoneNumber() ?? "",
                  style: AppTextStyle.interBlackW400F14)
                ..modifyStyle(
                  modifiedStyle: TextStyle(
                    color: AppColors.black.withValues(alpha: 0.8),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
