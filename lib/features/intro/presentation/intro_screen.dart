import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/theme/app_colors.dart';
import 'widgets/button_builder.dart';
import '../../../generated/translations.g.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hero_animation/hero_animation.dart';

import '../../../core/constants/app_images.dart';

@RoutePage()
class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0x00000033).withValues(alpha: 0.2),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(40.h),
        child: SafeArea(
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: 40.h,
            child: HeroAnimationScene(
              duration: const Duration(minutes: 500),
              child: Hero(
                tag: "logo",
                child: SvgPicture.asset(
                  AppImages.logo,
                  width: 200.w,
                  height: 36.h,
                ),
              ),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
          ),
          ButtonBuilder(setter: () => setState(() {})),
          Positioned(
            bottom: 200.h,
            child: SvgPicture.asset(AppImages.splashVector3),
          ),
          Positioned(
            bottom: 200.h,
            child: Container(
              width: MediaQuery.of(context).size.width,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                tr(LocaleKeys.transform_desc),
                textAlign: TextAlign.start,
                style: GoogleFonts.poppins(
                    color: AppColors.white,
                    fontSize: 40.sp,
                    fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
