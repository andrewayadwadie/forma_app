import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'package:gap/gap.dart';

class ProfileItemBuilder extends StatelessWidget {
  const ProfileItemBuilder({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.showBotttomBroder = true,
    this.isCircleIcon = false,
  });
  final String title;
  final String icon;
  final VoidCallback onTap;
  final bool showBotttomBroder;
  final bool isCircleIcon;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 32.w),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(isCircleIcon ? 10 : 0),
                  decoration: BoxDecoration(
                      color: isCircleIcon ? Color(0xffFAE3F2) : null,
                      shape: BoxShape.circle),
                  alignment: AlignmentDirectional.centerStart,
                  child: IconWidget(
                    iconConfig: IconConfig(
                      name: icon,
                      height: 18.h,
                      width: 22.w,
                      isCircle: isCircleIcon,
                    ),
                  ),
                ),
                Gap(10.w),
                AppText(
                  title: title,
                  style: AppTextStyle.poppinsbuttonTertiaryColorW400F16,
                ),
              ],
            ),
          ),
          Visibility(
            visible: showBotttomBroder,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10.w),
              child: Divider(
                thickness: 1,
                height: 0.0,
                color: Color(0xffE2E8F0),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
