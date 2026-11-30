import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/rounded_image.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import 'package:gap/gap.dart';

import '../../../../../core/shared_widgets/app_button/app_button.dart';

class LocationCard extends StatelessWidget {
  const LocationCard({
    super.key,
    required this.title,
    required this.icon,
    required this.image,
    required this.onTap,
  });

  final String title;
  final String icon;
  final VoidCallback onTap;
  final String image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: MediaQuery.sizeOf(context).width,
        height: 200.h,
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        child: Stack(
          children: [
            RoundedCachedImage(
              model: RoundedCachedImageModel(
                url: image,
                height: 200.h,
                width: MediaQuery.sizeOf(context).width,
                boxFit: BoxFit.cover,
                imageType: ImageTypes.assets,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            // Gradient overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black
                        .withValues(alpha: 0.7), // Semi-transparent black
                    Colors.black.withValues(alpha: 0.3), // Lighter black
                  ],
                  stops: [0.0, 0.5],
                ),
              ),
            ),
            // Content

            Padding(
              padding: EdgeInsetsDirectional.only(start: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  IconWidget(
                    iconConfig: IconConfig(
                      name: icon,
                      color: AppColors.grey400,
                    ),
                  ),
                  Gap(5.h),
                  AppText(
                    title: title,
                    style: AppTextStyle.interWhiteW500F28,
                  ),
                  Gap(25.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
