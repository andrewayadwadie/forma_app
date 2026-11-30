import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/router.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../data/models/program-model/program_model.dart';

class FormSliderItemCard extends StatelessWidget {
  const FormSliderItemCard(
      {super.key, required this.programModel, this.height, this.width});
  final ProgramModel programModel;
  final double? height;
  final double? width;

  double cardHeight(BuildContext context) =>
      height ?? MediaQuery.sizeOf(context).height * 0.7;

  double? cardWidth(BuildContext context) =>
      width ?? MediaQuery.sizeOf(context).width;

  double waveIconPosition(BuildContext context) {
    if (height != null) {
      return height! * 0.5;
    }
    return 310.h;
  }

  double contentPosition(BuildContext context) {
    if (height != null) {
      return height! * 0.3;
    }
    return 290.h;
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
              borderRadius: BorderRadius.circular(15),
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
                fit: BoxFit.cover,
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
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconWidget(
                      iconConfig: IconConfig(
                        name: AppIcons.watchLaterIcon,
                        color: Color(0xffFFD600),
                      ),
                    ),
                    Gap(5.w),
                    AppText.full(
                      title: "${programModel.numberOfWeeks} weeks\nDuration",
                      style: AppTextStyle.interWhiteW500F14,
                      textAlign: TextAlign.center,
                    )..modifyStyle(
                          modifiedStyle: TextStyle(
                        height: 1.4,
                      )),
                  ],
                ),
                Gap(10.h),
                AppButton.basic(
                  onTap: () {
                    context.router
                        .push(WorkoutLocationRoute(programModel: programModel));
                  },
                  title: LocaleKeys.learn_more,
                  appButtonConfig: AppButtonConfig(
                    width: 130.w,
                    borderRadius: 20.r,
                    height: 30.h,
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
