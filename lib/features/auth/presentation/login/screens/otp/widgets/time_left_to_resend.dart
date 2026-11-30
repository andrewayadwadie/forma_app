import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../../core/theme/app_colors.dart';
import '../../../../../../../generated/translations.g.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../bloc/login_bloc.dart';

class TimeLeftToResend extends StatelessWidget {
  const TimeLeftToResend({super.key});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: context.watch<LoginBloc>().state.seconds > 0,
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          children: [
            TextSpan(
              text: tr(LocaleKeys.send_another_code),
              style: GoogleFonts.inter(
                  color: AppColors.black,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400),
            ),
            TextSpan(
              text:
                  " 00:${context.watch<LoginBloc>().state.seconds.toString().padLeft(2, '0')}",
              style: GoogleFonts.inter(
                  color: AppColors.primaryColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
