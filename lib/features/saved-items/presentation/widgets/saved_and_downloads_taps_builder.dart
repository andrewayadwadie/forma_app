import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';

class SavedAndDownloadsTapsBuilder extends StatelessWidget
    implements PreferredSizeWidget {
  const SavedAndDownloadsTapsBuilder({
    super.key,
    required this.controller,
    required this.onChange,
  });

  final TabController? controller;
  final Function onChange;
  @override
  Widget build(BuildContext context) {
    return Row(
        children: List.generate(2, (index) {
      return Expanded(
        child: GestureDetector(
          onTap: () {
            controller?.animateTo(index);
            onChange();
          },
          child: Container(
            decoration: BoxDecoration(
                border: Border(
              bottom: BorderSide(
                color: controller?.index != index
                    ? AppColors.dimGrey
                    : Colors.black,
                width: controller?.index != index ? 0 : 1.5,
              ),
            )),
            alignment: Alignment.center,
            child: AppText(
              title: index == 0 ? LocaleKeys.saved : LocaleKeys.downloads,
              style: controller?.index == index
                  ? AppTextStyle.interGrey700W700F14
                  : AppTextStyle.interDimGrayW400F14,
            ),
          ),
        ),
      );
    }));
    //  TabBar(
    //   controller: controller,
    //   unselectedLabelStyle: GoogleFonts.inter(
    //       fontWeight: FontWeight.w400,
    //       fontSize: 14.sp,
    //       color: AppColors.dimGrey),
    //   labelStyle: GoogleFonts.inter(
    //       fontWeight: FontWeight.w700,
    //       fontSize: 14.sp,
    //       color: AppColors.grey700),
    //   indicatorSize: TabBarIndicatorSize.tab,
    //   indicatorColor: AppColors.black,
    //   automaticIndicatorColorAdjustment: false,
    //   tabs: [
    //     Tab(
    //       text: LocaleKeys.saved,
    //     ),
    //     Tab(
    //       text: LocaleKeys.downloads,
    //     )
    //   ],
    // );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(20.h);
}
