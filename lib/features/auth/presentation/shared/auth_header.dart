import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import 'package:hero_animation/hero_animation.dart';

class AuthHeader extends StatelessWidget implements PreferredSizeWidget {
  const AuthHeader(
      {super.key,
      this.title,
      this.showLogo = false,
      this.canPop = true,
      this.onBackPress,
      this.subtitle,
      this.bottom});
  final Widget? title;
  final bool showLogo;
  final bool canPop;
  final VoidCallback? onBackPress;
  final PreferredSizeWidget? bottom;
  final String? subtitle;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: AppBar(
      bottom: bottom,
      centerTitle: true,
      leadingWidth: 40.w,
      elevation: 0,
      shadowColor: Colors.white,
      scrolledUnderElevation: 0,
      leading: Visibility(
        visible: canPop,
        child: Container(
          margin: EdgeInsetsDirectional.only(start: 10.w),
          child: RotatedBox(
            quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
            child: IconWidget(
              iconConfig: IconConfig(
                name: AppIcons.arrowBackIcon,
                width: 40.w,
                height: 40.w,
                onTap: () {
                  if (onBackPress != null) {
                    onBackPress!();
                  } else {
                    context.router.maybePop();
                  }
                },
              ),
            ),
          ),
        ),
      ),
      title: title ??
          Visibility(
            visible: showLogo,
            child: SizedBox(
              width: 90.w,
              height: 20.h,
              child: HeroAnimationScene(
                duration: const Duration(minutes: 500),
                child: Hero(
                  tag: "logo",
                  child: Image.asset(
                    AppImages.darkLogo,
                  ),
                ),
              ),
            ),
          ),
    ));
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => bottom?.preferredSize.height == null
      ? Size.fromHeight(40.h)
      : Size.fromHeight(50.h + (bottom?.preferredSize.height ?? 0));
}
