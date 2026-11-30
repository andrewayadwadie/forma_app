import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../data/models/program-model/program_model.dart';
import 'widgets/location_card.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/router/router.dart';

@RoutePage()
class WorkoutLocationScreen extends StatelessWidget {
  const WorkoutLocationScreen({super.key, required this.programModel});
  final ProgramModel programModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          IconWidget(
            iconConfig: IconConfig(
              name: AppIcons.roundedWorkoutIcon,
            ),
          ),
          AppText(
            title: LocaleKeys.where_will_you_workout,
            style: AppTextStyle.interBlackW500F24,
          ),
          Gap(40.h),
          LocationCard(
            icon: AppIcons.miniWorkoutIcon,
            title: LocaleKeys.gym,
            onTap: () {
              context.router.push(UnSubscribeProgramDetailsRoute(
                  id: programModel.id ?? "", gym: true));
            },
            image: AppTestImages.gymLocation,
          ),
          Gap(20.h),
          LocationCard(
            icon: AppIcons.homeIcon,
            title: LocaleKeys.home,
            onTap: () {
              context.router.push(UnSubscribeProgramDetailsRoute(
                  id: programModel.id ?? "", gym: false));
            },
            image: AppTestImages.homeLocation,
          ),
        ],
      ),
    );
  }
}
