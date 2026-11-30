import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class ReferbannerBuilder extends StatelessWidget {
  const ReferbannerBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.r),
        color: Color(0xffEEEEEE),
      ),
      margin: EdgeInsets.symmetric(horizontal: 50.w, vertical: 5.h),
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                  title: LocaleKeys.refer_your_friends_to,
                  style: AppTextStyle.interBlackW500F24)
                ..modifyStyle(
                    modifiedStyle:
                        TextStyle(fontSize: 12.sp, color: Color(0xff333333))),
              Gap(10.h),
              SvgPicture.asset(
                AppIcons.textLogo,
                width: 140.w,
              )
            ],
          ),
          Container(
            width: 64.w,
            height: 64.w,
            padding: EdgeInsets.all(15.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xfffe12ac).withValues(alpha: 0.1),
            ),
            child: IconWidget(
              iconConfig: IconConfig(
                name: AppIcons.giftIcon,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
