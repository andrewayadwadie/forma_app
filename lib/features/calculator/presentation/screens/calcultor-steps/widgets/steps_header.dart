import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';

import '../../../../../../core/theme/app_colors.dart';

class StepsHeader extends StatelessWidget implements PreferredSizeWidget {
  const StepsHeader({super.key, this.tabsRouter});
  final TabsRouter? tabsRouter;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: AppBar(
      centerTitle: true,
      leadingWidth: 40.w,
      elevation: 0,
      shadowColor: AppColors.black,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.black,
      actions: [
        Container(
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            // alignment: Alignment.center,
            padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 15.w),
            child: AppText(
              title: "${(tabsRouter?.activeIndex ?? 0) + 1} of 5",
              style: AppTextStyle.interWhiteW700F14,
            ))
      ],
      leading: Container(
        margin: EdgeInsetsDirectional.only(start: 10.w),
        child: RotatedBox(
          quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
          child: IconWidget(
            iconConfig: IconConfig(
              name: AppIcons.arrowBackIcon,
              width: 40.w,
              height: 40.w,
              color: AppColors.white,
              onTap: () {
                if (tabsRouter?.activeIndex == 0) {
                  context.router.maybePop();
                } else {
                  tabsRouter?.setActiveIndex(tabsRouter!.activeIndex - 1);
                }
              },
            ),
          ),
        ),
      ),
    ));
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(40.h);
}
