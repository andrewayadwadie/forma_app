import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../enums/goal_enum.dart';
import '../../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/router/router.dart';
import '../../../../../../core/shared_widgets/selection_list_builder.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../bloc/calcultor_steps_bloc.dart';
import '../enums/calcultor_fields_enum.dart';

@RoutePage()
class GoalStepScreen extends StatelessWidget {
  const GoalStepScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Center(
        child: Column(
          children: [
            Gap(60.h),
            AppText(
              title: LocaleKeys.whats_your_goal,
              style: AppTextStyle.poppinsWhiteW800F24,
            ),
            Gap(20.h),
            BlocSelector<CalcultorStepsBloc, CalcultorStepsState, GoalEnum?>(
                selector: (state) {
              return state.goal;
            }, builder: (context, state) {
              return SelectionListBuilder(
                items: GoalEnum.values,
                onSelect: (value) {
                  context.read<CalcultorStepsBloc>().add(
                      CalcultorStepsEvent.updateField(
                          CalcultorFieldsEnum.goal, value));
                },
                activeIndex:
                    GoalEnum.values.indexOf(state ?? GoalEnum.fattLoss),
              );
            }),
          ],
        ),
      ),
      bottomNavigationBar: AppButton.outline(
          title: LocaleKeys.help_me_decide,
          onTap: () {
            context.router.push(
              VideoPlayerRoute(
                  videoUrl:
                      "https://videos.pexels.com/video-files/2785531/2785531-uhd_1440_2560_25fps.mp4",
                  isFullScreen: true),
            );
          },
          appButtonConfig: AppButtonConfig(
            borderRadius: 28.r,
            margin: EdgeInsets.symmetric(vertical: 20.h, horizontal: 10.w),
            width: MediaQuery.sizeOf(context).width,
          )),
    );
  }
}
