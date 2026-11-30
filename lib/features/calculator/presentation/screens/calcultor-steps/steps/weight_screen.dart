import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/weight_selector.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';
import '../bloc/calcultor_steps_bloc.dart';
import '../enums/calcultor_fields_enum.dart';

@RoutePage()
class WeightStepScreen extends StatelessWidget {
  const WeightStepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(80.h),
        AppText(
          title: LocaleKeys.whats_your_weight,
          style: AppTextStyle.poppinsWhiteW800F24,
        ),
        Gap(80.h),
        BlocSelector<CalcultorStepsBloc, CalcultorStepsState, int>(
          selector: (state) {
            return state.weight;
          },
          builder: (context, state) {
            return Column(
              children: [
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: state.toString(),
                        style: GoogleFonts.inter(
                            color: AppColors.white,
                            fontSize: 80.sp,
                            fontWeight: FontWeight.w800),
                      ),
                      TextSpan(
                        text: " ${tr(LocaleKeys.kg)}",
                        style: GoogleFonts.inter(
                            color: AppColors.grey400,
                            fontSize: 28.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
                WeightSelector(
                  value: state.toDouble(),
                  onValueChanged: (val) {
                    context.read<CalcultorStepsBloc>().add(
                        CalcultorStepsEvent.updateField(
                            CalcultorFieldsEnum.weight, val.toInt()));
                  },
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
