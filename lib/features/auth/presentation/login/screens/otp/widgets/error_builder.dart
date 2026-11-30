import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../../core/theme/app_colors.dart';
import 'package:gap/gap.dart';

import '../../../bloc/login_bloc.dart';

class ErrorBuilder extends StatelessWidget {
  const ErrorBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      builder: (context, state) {
        return Visibility(
          visible: state.errorMsg != null,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 5.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 5.w,
                  height: 5.w,
                  decoration: BoxDecoration(
                      color: AppColors.red, shape: BoxShape.circle),
                ),
                Gap(5.w),
                AppText(
                  title: state.errorMsg ?? "",
                  style: AppTextStyle.interRedW400F14,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
