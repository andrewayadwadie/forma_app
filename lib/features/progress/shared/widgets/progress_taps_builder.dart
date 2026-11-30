import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/constants/app_icons.dart';

class ProgressTapsBuilder extends StatelessWidget
    implements PreferredSizeWidget {
  const ProgressTapsBuilder({
    super.key,
    required this.controller,
    required this.onChange,
  });

  final TabController? controller;
  final Function onChange;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(2, (index) {
            return GestureDetector(
              onTap: () {
                controller?.animateTo(index);
                onChange();
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
                width: 165.w,
                decoration: BoxDecoration(
                  borderRadius: index == controller?.index
                      ? BorderRadius.only(
                          topLeft: Radius.circular(8.r),
                          topRight: Radius.circular(8.r),
                        )
                      : null,
                  color: index == controller?.index
                      ? Color(0xffFE12AC).withValues(alpha: 0.1)
                      : Colors.transparent,
                  border: controller?.index == index
                      ? Border(
                          bottom: BorderSide(
                            color: AppColors.primaryColor,
                            width: 1.5,
                          ),
                        )
                      : null,
                ),
                alignment: Alignment.center,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconWidget(
                      iconConfig: IconConfig(
                        name: index == 0
                            ? AppIcons.milestonesIcon
                            : AppIcons.photoLlibraryIcon,
                        color: controller?.index == index
                            ? AppColors.primaryColor
                            : AppColors.black,
                        width: 16.w,
                        height: 16.w,
                      ),
                    ),
                    Gap(10.w),
                    AppText(
                      title: index == 0
                          ? LocaleKeys.milestones
                          : LocaleKeys.photos,
                      style: controller?.index == index
                          ? AppTextStyle.poppinsPrimaryW600F14
                          : AppTextStyle.poppinsBlackW400F10,
                    )..modifyStyle(
                          modifiedStyle: TextStyle(
                        fontSize: 16.sp,
                      )),
                  ],
                ),
              ),
            );
          })),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(20.h);
}
