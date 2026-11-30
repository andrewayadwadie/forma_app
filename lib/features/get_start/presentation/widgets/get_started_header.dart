import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class GetStartedHeader extends StatelessWidget {
  const GetStartedHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 120.h,
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AppText(
                title: LocaleKeys.get_start,
                style: AppTextStyle.poppinsWhiteW500F17),
            Gap(20.h),
            SvgPicture.asset(AppImages.logo),
            Gap(15.h),
            AppText(
                title: LocaleKeys.welcome_forma,
                style: AppTextStyle.poppinsWhiteW500F17),
          ],
        ),
      ),
    );
  }
}
