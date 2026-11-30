import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../forma/data/models/program-model/program_model.dart';

class SubscribedProgramCard extends StatelessWidget {
  const SubscribedProgramCard(
      {super.key, required this.programModel, required this.progress});
  final ProgramModel programModel;
  final int progress;
  double cardHeight(BuildContext context) =>
      MediaQuery.sizeOf(context).height * 0.43;

  double? cardWidth(BuildContext context) => MediaQuery.sizeOf(context).width;

  double waveIconPosition(BuildContext context) {
    return 90.h;
  }

  double contentPosition(BuildContext context) {
    return 90.h;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.router.push(WorkoutLocationRoute(programModel: programModel)),
      child: Stack(
        children: [
          Container(
            width: cardWidth(context),
            height: cardHeight(context),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15.r),
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 0.5,
                colors: [
                  Color.fromRGBO(0, 0, 0, 0.05),
                  Color.fromRGBO(0, 0, 0, 0.15),
                ],
                stops: [0.505, 1.0],
              ),
              image: DecorationImage(
                fit: BoxFit.fill,
                image: NetworkImage(
                  programModel.image!,
                ),
              ),
            ),
          ),
          PositionedDirectional(
            top: waveIconPosition(context),
            start: 40.w,
            child: IconWidget(
              iconConfig: IconConfig(
                name: AppIcons.waveIcon,
                width: 300.w,
              ),
            ),
          ),
          PositionedDirectional(
            top: contentPosition(context),
            start: 35.w,
            child: Column(
              children: [
                AppText.full(
                  title: programModel.name ?? "",
                  style: AppTextStyle.poppinsWhiteW800F54,
                  textAlign: TextAlign.center,
                )..modifyStyle(
                      modifiedStyle: TextStyle(
                    height: 1.2,
                  )),
                Gap(5.h),
                AppText.full(
                  title: programModel.description ?? "",
                  style: AppTextStyle.interWhiteW500F14,
                  textAlign: TextAlign.center,
                )..modifyStyle(
                      modifiedStyle: TextStyle(
                    height: 1,
                  )),
                Gap(10.h),
                CircularProgressBar(percentage: progress.toDouble()),
                Gap(10.h),
                AppButton.basic(
                  onTap: () {
                    context.router
                        .push(WorkoutLocationRoute(programModel: programModel));
                  },
                  title: LocaleKeys.continue_workout,
                  appButtonConfig: AppButtonConfig(
                    width: 200.w,
                    borderRadius: 40.r,
                    padding: EdgeInsets.symmetric(
                      vertical: 7.h,
                      horizontal: 25.w,
                    ),
                    height: 40.h,
                    textStyle: AppTextStyle.poppinsWhiteW700F16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CircularProgressBar extends StatelessWidget {
  final double percentage;

  const CircularProgressBar({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Background Circle
        SizedBox(
          width: 50.w,
          height: 50.w,
          child: CircularProgressIndicator(
            value: 1.0, // Full circle background
            strokeWidth: 6,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.grey.shade800),
          ),
        ),
        // Progress Circle
        SizedBox(
          width: 50.w,
          height: 50.w,
          child: CircularProgressIndicator(
            value: percentage / 100, // Progress value (e.g., 23%)
            strokeWidth: 6,
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            backgroundColor: Colors.transparent,
          ),
        ),
        // Percentage Text
        Text(
          '${percentage.toInt()}%',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
