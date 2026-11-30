import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'package:gap/gap.dart';

class CalculateCardBuilder extends StatelessWidget {
  const CalculateCardBuilder({
    super.key,
    required this.title,
    required this.color,
    required this.icon,
    required this.number,
    required this.unit,
  });
  final String title;
  final Color color;
  final String icon;
  final String number;
  final String unit;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        boxShadow: [
          BoxShadow(
            color: Color(0x1F000000),
            blurRadius: 20,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 75.w,
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8.r),
                topRight: Radius.circular(8.r),
              ),
            ),
            child: AppText.full(
                title: title,
                maxLines: 1,
                textAlign: TextAlign.center,
                style: AppTextStyle.poppinsBlackW600F10),
          ),
          Gap(10.h),
          IconWidget(
            iconConfig: IconConfig(name: icon),
          ),
          Gap(5.h),
          AppText(title: number, style: AppTextStyle.poppinsBlackW600F20)
            ..modifyStyle(modifiedStyle: TextStyle(color: Color(0xff121212))),
          Gap(5.h),
          AppText(title: unit, style: AppTextStyle.poppinsBlackW400F10),
          Gap(10.h),
        ],
      ),
    );
  }
}
