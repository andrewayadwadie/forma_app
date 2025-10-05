import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_icons.dart';

import '../../../core/shared_widgets/app_button/app_button.dart';
import '../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../core/shared_widgets/text/app_text.dart';
import '../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../core/theme/app_colors.dart';
import 'nav_items_list.dart';

class AppNavBar extends StatefulWidget {
  const AppNavBar({super.key, required this.activeIndex, required this.onTap});
  final int activeIndex;
  final Function(int) onTap;

  @override
  State<AppNavBar> createState() => _AppNavBarState();
}

class _AppNavBarState extends State<AppNavBar> {
  Color? iconColor(int index) {
    return widget.activeIndex == index
        ? AppColors.primaryColor
        : Colors.grey.shade500;
  }

  String icon(int index) {
    if (index == 2) {
      if (widget.activeIndex == 2) {
        return AppIcons.filledLogoIcon;
      } else {
        return AppIcons.logoIcon;
      }
    } else {
      return items[index].icon;
    }
  }

  List items = [];
  @override
  void initState() {
    items = NavItemsList.navIcons(context);
    setState(() {});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 80.h,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        color: widget.activeIndex == 4 ? AppColors.black : AppColors.white,
        border: Border.all(
          color: Color(0x0D000000),
          width: 0,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          return GestureDetector(
            onTap: () {},
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconWidget(
                    iconConfig: IconConfig(
                      name: icon(index),
                      width: items[index].title == null ? 50.w : 30.w,
                      height: items[index].title == null ? 50.w : 30.w,
                      isCircle: true,
                      color: iconColor(index),
                      iconType: items[index].iconType,
                      onTap: () => widget.onTap(index),
                    ),
                  ),
                  if (items[index].title != null)
                    Container(
                      margin: EdgeInsets.only(top: 5),
                      child: AppText.full(
                        title: tr(items[index].title),
                        maxLines: 1,
                        style: widget.activeIndex != index
                            ? AppTextStyle.interNavGaryColorW600F10
                            : AppTextStyle.interPrimaryW800F10,
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
