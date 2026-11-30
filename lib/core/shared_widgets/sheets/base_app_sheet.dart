import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_icons.dart';
import '../text/app_text.dart';
import '../text/app_text_style_enum.dart';

import '../../../generated/translations.g.dart';
import '../../theme/app_colors.dart';
import '../app_button/app_button.dart';

class AppSheetModel {
  final BuildContext context;
  final String title;
  final AppButtonConfig? cancelButttonConfig;
  final AppButtonConfig? doneButttonConfig;
  final VoidCallback? onDone;
  final VoidCallback? onCancel;
  final Widget? customCancelButton;
  final String? doneTitle;
  final String? cancelTitle;
  final Widget? child;
  final double? height;
  final Color? backgroundColor;
  AppSheetModel({
    required this.context,
    required this.title,
    this.cancelButttonConfig,
    this.onDone,
    this.child,
    this.height,
    this.cancelTitle,
    this.doneTitle,
    this.customCancelButton,
    this.doneButttonConfig,
    this.onCancel,
    this.backgroundColor,
  });
}

void showBaseAppSheet(AppSheetModel appSheetModel) {
  Widget getCancelButton(BuildContext ctx) {
    if (appSheetModel.customCancelButton != null) {
      return appSheetModel.customCancelButton!;
    } else if (appSheetModel.customCancelButton == null &&
        appSheetModel.onCancel != null) {
      return AppButton.icon(
        iconConfig: IconConfig(
          name: AppIcons.iosArrowBackIcon,
          quarterTurns:
              appSheetModel.context.locale.languageCode == "ar" ? 2 : 0,
        ),
        appButtonConfig: AppButtonConfig(
            padding: EdgeInsets.zero,
            backgroundColor: AppColors.white,
            elevation: 0,
            width: appSheetModel.cancelButttonConfig?.width ?? 75.w,
            textStyle: appSheetModel.cancelButttonConfig?.textStyle ??
                AppTextStyle.interBlueW400F15),
        title: tr(appSheetModel.cancelTitle ?? LocaleKeys.back),
        onTap: () {
          ctx.router.maybePopTop();
          appSheetModel.onCancel!();
        },
      );
    } else {
      return SizedBox.shrink();
    }
  }

  showModalBottomSheet(
    context: appSheetModel.context,
    enableDrag: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return AnimatedPadding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(appSheetModel.context).viewInsets.bottom),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: Container(
          height: appSheetModel.height ?? 250.h,
          decoration: BoxDecoration(
            color: appSheetModel.backgroundColor ?? Colors.white,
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
              SizedBox(height: 10.h),
              AppBar(
                centerTitle: true,
                leading: getCancelButton(ctx),
                leadingWidth: 75.w,
                backgroundColor:
                    appSheetModel.backgroundColor ?? AppColors.white,
                title: AppText(
                    title: tr(appSheetModel.title),
                    style: AppTextStyle.poppinsBlackW500F17),
              ),
              if (appSheetModel.child != null) appSheetModel.child!
            ],
          ),
        ),
      );
    },
  );
}
