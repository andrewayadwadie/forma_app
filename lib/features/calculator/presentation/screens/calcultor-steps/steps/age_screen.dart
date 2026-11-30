import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../widgets/age_selector.dart';
import '../../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/theme/app_colors.dart';
import '../bloc/calcultor_steps_bloc.dart';
import '../enums/calcultor_fields_enum.dart';

@RoutePage()
class AgeStepScreen extends StatelessWidget {
  const AgeStepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          Gap(80.h),
          AppText(
            title: LocaleKeys.whats_your_age,
            style: AppTextStyle.poppinsWhiteW800F24,
          ),
          Gap(20.h),
          BlocSelector<CalcultorStepsBloc, CalcultorStepsState, int>(
            selector: (state) {
              return state.age;
            },
            builder: (context, state) {
              return AgeSelector(
                onSelect: (selectedyear) {
                  context.read<CalcultorStepsBloc>().add(
                      CalcultorStepsEvent.updateField(
                          CalcultorFieldsEnum.age, selectedyear));
                },
                selectedYear: state,
              );
            },
          ),
        ],
      ),
    );
  }
}
