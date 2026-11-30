import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../loading_widget.dart';
import '../rounded_image.dart';
import '../text/app_text_style_enum.dart';

import '../../theme/app_colors.dart';
import '../text/app_text.dart';
import 'icon_widget.dart';

enum ButtonType { basic, icon, outline, fabicon, text, bottomOfScreen }

class AppButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String? title;
  final bool isFlatButton;
  final IconConfig? iconConfig;
  final bool enable;
  final AppButtonConfig? appButtonConfig;
  final bool haveShadow;
  final bool loading;
  final ButtonType type;
  final bool rightIcon;

  const AppButton._({
    required this.onTap,
    required this.type,
    this.appButtonConfig,
    this.title,
    this.iconConfig,
    this.haveShadow = false,
    this.isFlatButton = false,
    this.enable = true,
    this.loading = false,
    this.rightIcon = false,
  });

  factory AppButton.basic({
    required VoidCallback? onTap,
    required String title,
    AppButtonConfig? appButtonConfig,
    bool haveShadow = false,
    IconConfig? iconConfig,
    bool loading = false,
    bool enabled = true,
    bool rightIcon = false,
  }) {
    return AppButton._(
      title: title,
      loading: loading,
      onTap: onTap,
      type: ButtonType.basic,
      haveShadow: haveShadow,
      appButtonConfig: appButtonConfig,
      iconConfig: iconConfig,
      enable: enabled,
      rightIcon: rightIcon,
    );
  }

  factory AppButton.bottomOfScreen({
    required VoidCallback onTap,
    required String title,
    AppButtonConfig? appButtonConfig,
    bool haveShadow = false,
    IconConfig? iconConfig,
    bool? enable,
    bool loading = false,
  }) {
    return AppButton._(
      title: title,
      onTap: onTap,
      type: ButtonType.bottomOfScreen,
      haveShadow: haveShadow,
      appButtonConfig: appButtonConfig,
      iconConfig: iconConfig,
      enable: enable ?? true,
      loading: loading,
    );
  }

  factory AppButton.icon({
    String? title,
    required VoidCallback onTap,
    required IconConfig iconConfig,
    bool haveShadow = false,
    AppButtonConfig? appButtonConfig,
  }) {
    return AppButton._(
      title: title,
      type: ButtonType.icon,
      onTap: onTap,
      haveShadow: haveShadow,
      iconConfig: iconConfig,
      appButtonConfig: appButtonConfig,
    );
  }

  factory AppButton.outline({
    required String title,
    required VoidCallback onTap,
    IconConfig? iconConfig,
    bool haveShadow = false,
    AppButtonConfig? appButtonConfig,
  }) {
    return AppButton._(
      title: title,
      type: ButtonType.outline,
      onTap: onTap,
      isFlatButton: true,
      haveShadow: haveShadow,
      iconConfig: iconConfig,
      appButtonConfig: appButtonConfig,
    );
  }

  factory AppButton.fabIcon({
    String? title,
    required VoidCallback onTap,
    bool haveShadow = false,
    required IconConfig iconConfig,
    AppButtonConfig? appButtonConfig,
  }) {
    return AppButton._(
      onTap: onTap,
      iconConfig: iconConfig,
      haveShadow: haveShadow,
      appButtonConfig: appButtonConfig,
      type: ButtonType.fabicon,
    );
  }

  factory AppButton.text({
    String? title,
    required VoidCallback onTap,
    bool haveShadow = false,
    AppButtonConfig? appButtonConfig,
  }) {
    return AppButton._(
      title: title,
      onTap: onTap,
      type: ButtonType.text,
      haveShadow: haveShadow,
      appButtonConfig: appButtonConfig,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: type == ButtonType.bottomOfScreen
          ? MediaQuery.of(context).size.width
          : null,
      padding: type == ButtonType.bottomOfScreen
          ? EdgeInsets.only(
              top: 16.w,
              bottom: 40.h,
              left: 16.w,
              right: 16.w,
            )
          : null,
      margin: appButtonConfig?.margin,
      decoration: BoxDecoration(
        color: type == ButtonType.bottomOfScreen ? Colors.transparent : null,
        boxShadow: haveShadow
            ? [
                BoxShadow(
                  color: Colors.black.withValues(
                      alpha: 0.2), // Adjust the shadow color and opacity
                  spreadRadius:
                      5, // Increase the spread radius for a larger shadow
                  blurRadius:
                      15, // Increase the blur radius for a softer shadow
                  offset: const Offset(
                      0, 5), // Adjust the vertical offset for a lower shadow
                ),
              ]
            : null,
      ),
      child: loading
          ? const LoadingWidget()
          : ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: getBackgroundColor(),
                padding: appButtonConfig?.padding ?? _scaledPadding(context),
                side: getBorder(),
                elevation: elevation,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                      appButtonConfig?.borderRadius ?? 8.0),
                ),
                minimumSize: Size(appButtonConfig?.width ?? 280.w,
                    appButtonConfig?.height ?? 50.h),
                fixedSize: Size(appButtonConfig?.width ?? 280.w,
                    appButtonConfig?.height ?? 50.h),
              ),
              child: Row(
                mainAxisAlignment: appButtonConfig?.mainAxisAlignment ??
                    MainAxisAlignment.center,
                children: [
                  rightIcon
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (title != null)
                              AppText(
                                  title: tr(title!), style: _getTextStyle()),
                            if (title != null && iconConfig != null)
                              const SizedBox(width: 5),
                            showProperIconWidget(),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            showProperIconWidget(),
                            if (title != null && iconConfig != null)
                              const SizedBox(width: 5),
                            if (title != null)
                              AppText(
                                  title: tr(title!), style: _getTextStyle()),
                          ],
                        ),
                ],
              ),
            ),
    );
  }

  double? get elevation {
    if (enable == false) return 0;
    if (appButtonConfig?.elevation != null) return appButtonConfig!.elevation;
    return type == ButtonType.text ? 0 : 2.0;
  }

  AppTextStyle _getTextStyle() {
    if (enable == false) {
      return AppTextStyle.interMediumGrayW700F16;
    }
    if (appButtonConfig?.textStyle != null) {
      return appButtonConfig!.textStyle!;
    } else if (type == ButtonType.text) {
      return AppTextStyle.whiteW800F16;
    } else {
      return AppTextStyle.whiteW800F16;
    }
  }

  Widget showProperIconWidget() {
    if (iconConfig != null) {
      return IconWidget(iconConfig: iconConfig!);
    } else {
      return const SizedBox.shrink();
    }
  }

  Color? getBackgroundColor() {
    if (enable == false) {
      return AppColors.buttonDisabledColor;
    }
    if (appButtonConfig?.backgroundColor != null) {
      return appButtonConfig?.backgroundColor;
    } else if (isFlatButton) {
      return Colors.transparent;
    } else if (type == ButtonType.text) {
      return Colors.white;
    } else if (!enable) {
      return const Color(0xffFFEFB2);
    } else {
      return AppColors.primaryColor;
    }
  }

  BorderSide? getBorder() {
    if (appButtonConfig?.border != null) {
      return appButtonConfig!.border;
    } else if (isFlatButton) {
      return const BorderSide(color: AppColors.primaryColor, width: 1);
    } else if (type == ButtonType.text) {
      return null;
    } else {
      return null;
    }
  }

  EdgeInsetsGeometry _scaledPadding(BuildContext context) {
    return ButtonStyleButton.scaledPadding(
      const EdgeInsets.symmetric(horizontal: 16),
      const EdgeInsets.symmetric(horizontal: 8),
      const EdgeInsets.symmetric(horizontal: 4),
      MediaQuery.textScalerOf(context).scale(14) / 14,
    );
  }
}

class IconConfig {
  final String name;
  final double? width;
  final double? height;
  final Color? color;
  final Color? bkcolor;
  final VoidCallback? onTap;
  final EdgeInsets? padding;
  final bool? isCircle;
  final ImageTypes iconType;
  final int? quarterTurns;
  IconConfig({
    required this.name,
    this.color,
    this.onTap,
    this.padding,
    this.bkcolor,
    this.isCircle,
    this.iconType = ImageTypes.svg,
    this.quarterTurns,
    this.height,
    this.width,
  });
}

class AppButtonConfig {
  final Color? backgroundColor;
  final BorderSide? border;
  final double? width;
  final double? height;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final AppTextStyle? textStyle;
  final MainAxisAlignment? mainAxisAlignment;
  final double? elevation;

  AppButtonConfig({
    this.backgroundColor,
    this.border,
    this.padding,
    this.height,
    this.width,
    this.textStyle,
    this.borderRadius,
    this.mainAxisAlignment,
    this.elevation,
    this.margin,
  });
}
