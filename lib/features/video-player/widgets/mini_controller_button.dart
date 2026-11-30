import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/shared_widgets/app_button/app_button.dart';
import '../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../core/shared_widgets/text/app_text.dart';
import '../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../core/theme/app_colors.dart';
import 'package:gap/gap.dart';

class MiniControllerButton extends StatelessWidget {
  const MiniControllerButton(
      {super.key,
      required this.icon,
      required this.onTap,
      required this.title});
  final String icon;
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColors.black.withValues(alpha: 0.3),
            shape: BoxShape.circle,
          ),
          child: IconWidget(
            iconConfig: IconConfig(
              onTap: () => onTap(),
              name: icon,
            ),
          ),
        ),
        Gap(10.h),
        AppText(
          title: title,
          style: AppTextStyle.interGray400W600F12,
        )
      ],
    );
  }
}
