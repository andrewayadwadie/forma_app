import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';
import '../bloc/calcultor_steps_bloc.dart';
import '../enums/calcultor_fields_enum.dart';
import '../widgets/height_selector.dart';

@RoutePage()
class HeightStepScreen extends StatelessWidget {
  const HeightStepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          Gap(50.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 50.w),
            child: AppText.full(
              title: LocaleKeys.whats_your_height,
              style: AppTextStyle.poppinsWhiteW800F24,
              textAlign: TextAlign.center,
            ),
          ),
          Gap(50.h),
          BlocSelector<CalcultorStepsBloc, CalcultorStepsState, int>(
            selector: (state) {
              return state.height;
            },
            builder: (context, state) {
              return Row(
                children: [
                  Column(
                    children: [
                      Text(
                        state.toString(),
                        style: GoogleFonts.inter(
                            color: AppColors.white,
                            fontSize: 80.sp,
                            fontWeight: FontWeight.w800),
                      ),
                      Text(
                        " ${tr(LocaleKeys.cm)}",
                        style: GoogleFonts.inter(
                            color: AppColors.grey400,
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Spacer(),
                  HeightSelector(
                    value: state.toDouble(),
                    onValueChanged: (value) {
                      context.read<CalcultorStepsBloc>().add(
                          CalcultorStepsEvent.updateField(
                              CalcultorFieldsEnum.height, value.toInt()));
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
