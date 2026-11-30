import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/theme/app_colors.dart';

class OpenPopupButton extends StatelessWidget {
  const OpenPopupButton(
      {super.key, required this.isFinish, required this.onChangeFinishStatus});
  final bool isFinish;
  final VoidCallback? onChangeFinishStatus;
  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      end: isFinish ? 20.w : 40.w,
      bottom: isFinish ? 200.h : 170.h,
      child: GestureDetector(
        onTap: onChangeFinishStatus,
        child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.all(15),
          width: 50.w,
          height: 50.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.white.withValues(alpha: 0.3),
          ),
          child: IconWidget(
            iconConfig: IconConfig(
              name: isFinish ? AppIcons.closeIcon : AppIcons.dots,
            ),
          ),
        ),
      ),
    );
  }
}
