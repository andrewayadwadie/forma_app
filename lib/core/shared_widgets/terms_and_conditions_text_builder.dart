import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../features/terms/presentation/widgets/terms_conditions.dart';
import '../../generated/translations.g.dart';
import '../theme/app_colors.dart';

class TermsAndConditionsTextBuilder extends StatelessWidget {
  const TermsAndConditionsTextBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            TextSpan(
              text: tr(LocaleKeys.by_continue_desc),
              style: GoogleFonts.inter(
                  color: AppColors.white,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w200),
            ),
            TextSpan(
              text: " ${tr(LocaleKeys.terms_conditions)}",
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  showAppTermsAndConditions(context);
                },
              style: GoogleFonts.inter(
                  color: AppColors.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500),
            ),
            TextSpan(
              text: " ${tr(LocaleKeys.and)}",
              style: GoogleFonts.inter(
                  color: AppColors.white,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w200),
            ),
            TextSpan(
              text: " ${tr(LocaleKeys.privacy_policy)}",
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  showAppTermsAndConditions(context);
                },
              style: GoogleFonts.inter(
                  color: AppColors.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
