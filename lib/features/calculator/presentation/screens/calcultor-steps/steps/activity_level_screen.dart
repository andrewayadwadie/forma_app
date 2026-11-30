import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/selection_list_builder.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../enums/activity_levels_enum.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../generated/translations.g.dart';
import '../bloc/calcultor_steps_bloc.dart';
import '../enums/calcultor_fields_enum.dart';

@RoutePage()
class ActivityLevelStepScreen extends StatelessWidget {
  const ActivityLevelStepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: Column(
          children: [
            Gap(60.h),
            AppText(
              title: LocaleKeys.whats_your_activity_level,
              style: AppTextStyle.poppinsWhiteW800F24,
            ),
            Gap(20.h),
            BlocSelector<CalcultorStepsBloc, CalcultorStepsState,
                ActivityLevelsEnum?>(selector: (state) {
              return state.activityLevels;
            }, builder: (context, state) {
              return SelectionListBuilder(
                items: ActivityLevelsEnum.values,
                onSelect: (value) {
                  context.read<CalcultorStepsBloc>().add(
                      CalcultorStepsEvent.updateField(
                          CalcultorFieldsEnum.activity, value));
                },
                activeIndex: ActivityLevelsEnum.values
                    .indexOf(state ?? ActivityLevelsEnum.sedentary),
              );
            }),
          ],
        ),
      ),
    );
  }
}
