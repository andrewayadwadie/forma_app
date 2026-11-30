import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/sheets/base_app_sheet.dart';
import '../../../../../core/theme/app_colors.dart';
import '../bloc/unsubscribe_program_bloc.dart';

showSubscribeSheet(BuildContext context) {
  showBaseAppSheet(
    AppSheetModel(
        context: context,
        title: LocaleKeys.subscribe_to_program,
        onCancel: () {},
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AppText(
                title: LocaleKeys.continue_in_browser,
                style: AppTextStyle.interDimGrayW500F16,
              ),
              Gap(30.h),
              AppButton.outline(
                title: LocaleKeys.open_system_browser,
                iconConfig: IconConfig(
                  name: AppIcons.shareIcon,
                ),
                onTap: () {
                  if (context
                          .read<UnsubscribeProgramBloc>()
                          .state
                          .programDetails
                          ?.id !=
                      null) {
                    context.router.replace(PreviewProgramRoute(
                        id: context
                            .read<UnsubscribeProgramBloc>()
                            .state
                            .programDetails!
                            .id!,
                        gym: context
                            .read<UnsubscribeProgramBloc>()
                            .state
                            .gymVideo));
                  }
                },
                appButtonConfig: AppButtonConfig(
                  width: MediaQuery.sizeOf(context).width - 40.w,
                  border: BorderSide(color: AppColors.primaryColor, width: 1),
                  backgroundColor: AppColors.white,
                  textStyle: AppTextStyle.interPrimaryW700F16,
                ),
              )
            ],
          ),
        )),
  );
}
