import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_icons.dart';
import '../app_button/app_button.dart';
import '../app_button/icon_widget.dart';
import '../text/app_text.dart';
import '../text/app_text_style_enum.dart';

class DefaultAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DefaultAppBar(
      {super.key,
      required this.title,
      this.onBackBuilder,
      this.leadingWidth,
      this.bkColor,
      this.bottomWidget,
      this.titleBuilder,
      this.actions = const []});
  final String title;
  final Widget? onBackBuilder;
  final double? leadingWidth;
  final PreferredSizeWidget? bottomWidget;
  final Color? bkColor;
  final Widget? titleBuilder;
  final List<Widget> actions;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: AppBar(
        centerTitle: true,
        leadingWidth: leadingWidth ?? 50.w,
        elevation: 0,
        shadowColor: Colors.white,
        backgroundColor: bkColor ?? Colors.white,
        scrolledUnderElevation: 0,
        leading: Visibility(
          visible: context.router.canPop(),
          child: onBackBuilder ??
              Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Color(0xffFAE3F2).withValues(alpha: 0.4),
                  shape: BoxShape.circle,
                ),
                margin: EdgeInsetsDirectional.only(start: 10.w),
                child: IconWidget(
                  iconConfig: IconConfig(
                    name: AppIcons.arrowBackIcon,
                    onTap: () => context.router.maybePop(),
                  ),
                ),
              ),
        ),
        title: titleBuilder ??
            AppText(
              title: title,
              style: AppTextStyle.interbuttonTertiaryColorW700F16,
            ),
        bottom: bottomWidget,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize =>
      Size.fromHeight(bottomWidget != null ? 100.h : 60.h);
}
