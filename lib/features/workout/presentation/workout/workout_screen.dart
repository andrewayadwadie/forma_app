import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/day-model/day_model.dart';

import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';
import '../../../program-day/presentation/widgets/program_day_header_builder.dart';

@RoutePage()
class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key, required this.day});
  final DayModel day;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: AppButton.basic(
        appButtonConfig: AppButtonConfig(
          width: MediaQuery.sizeOf(context).width,
          borderRadius: 20.r,
          margin: EdgeInsets.symmetric(horizontal: 20.w),
        ),
        onTap: () {},
        title: tr(LocaleKeys.start_workout),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ProgramDayHeaderBuilder(
              day: day,
              onProgress: (x, y) {},
            ),
          ],
        ),
      ),
    );
  }
}
