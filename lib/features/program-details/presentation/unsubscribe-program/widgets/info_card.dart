import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'package:gap/gap.dart';

class InfoCard extends StatelessWidget {
  const InfoCard(
      {super.key,
      required this.icon,
      required this.subTitle,
      required this.title});
  final String icon;
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconWidget(
            iconConfig: IconConfig(
              name: icon,
              color: Color(0xffFFD600),
            ),
          ),
          Gap(5.w),
          Column(
            children: [
              AppText.full(
                title: title,
                style: AppTextStyle.interWhiteW500F14,
                textAlign: TextAlign.center,
              )..modifyStyle(
                    modifiedStyle: TextStyle(
                  height: 1.4,
                )),
              AppText.full(
                title: subTitle,
                style: AppTextStyle.poppinsDimGrayW500F10,
                textAlign: TextAlign.center,
              )..modifyStyle(
                    modifiedStyle: TextStyle(
                  color: Color(0xffD1D1D1),
                  fontSize: 11.sp,
                  height: 1.6,
                )),
            ],
          ),
        ],
      ),
    );
  }
}
