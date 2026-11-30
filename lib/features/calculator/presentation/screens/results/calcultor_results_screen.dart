import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'widgets/calories_builder.dart';
import 'widgets/carb_levels_builder.dart';
import 'widgets/macros_builder.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import '../../../../bottom-tabs/bottom_tabs.dart';
import '../../../data/models/tdee_model.dart';

@RoutePage()
class CalcultorResultsScreen extends StatefulWidget {
  const CalcultorResultsScreen({super.key, required this.tdeeModel});
  final TdeeModel tdeeModel;

  @override
  State<CalcultorResultsScreen> createState() => _CalcultorResultsScreenState();
}

class _CalcultorResultsScreenState extends State<CalcultorResultsScreen> {
  int _activeCarbLevelIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          children: [
            Gap(80.h),
            IconWidget(
              iconConfig: IconConfig(
                name: AppIcons.darkLogoIcon,
                width: 50.w,
                height: 50.w,
              ),
            ),
            Gap(20.h),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: tr(LocaleKeys.well_done),
                    style: GoogleFonts.inter(
                        color: AppColors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w500),
                  ),
                  TextSpan(
                    text: "Mayan \n",
                    style: GoogleFonts.inter(
                        color: AppColors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w700),
                  ),
                  TextSpan(
                    text: tr(LocaleKeys.here_results),
                    style: GoogleFonts.inter(
                        color: AppColors.white,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            Gap(30.h),
            CaloriesBuilder(calories: widget.tdeeModel.calories ?? 0),
            Gap(30.h),
            CarbLevelsBuilder(
                onTab: (indexx) =>
                    setState(() => _activeCarbLevelIndex = indexx),
                activeIndex: _activeCarbLevelIndex),
            Gap(30.h),
            MacrosBuilder(
              tdeeModel: widget.tdeeModel,
              activeCarbLevelIndex: _activeCarbLevelIndex,
            ),
            Spacer(),
            DownloadEbookBuilder(),
            Gap(20.h),
            ButtonsBarBuilder(),
            Gap(30.h),
          ],
        ),
      ),
    );
  }
}

class ButtonsBarBuilder extends StatelessWidget {
  const ButtonsBarBuilder({super.key});
  double width(BuildContext context) {
    return ((MediaQuery.sizeOf(context).width) / 2) - 40.w;
  }

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      AppButton.basic(
        onTap: () {
          context.router.replace(CalcultorStepsRoute());
        },
        title: LocaleKeys.retake,
        appButtonConfig: AppButtonConfig(
            width: width(context),
            backgroundColor: AppColors.buttonSecondaryColor,
            textStyle: AppTextStyle.interPrimaryW700F16),
      ),
      Gap(10.w),
      AppButton.basic(
          appButtonConfig: AppButtonConfig(
            width: width(context),
            textStyle: AppTextStyle.interWhiteW700F12,
          ),
          onTap: () {
            popToTabIndex(context, 0);
          },
          title: LocaleKeys.save_to_home_page),
    ]);
  }
}

class DownloadEbookBuilder extends StatelessWidget {
  const DownloadEbookBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xff1F1F1F),
        borderRadius: BorderRadius.circular(8.r),
      ),
      padding: EdgeInsets.all(8),
      child: Row(
        children: [
          AppText(
            title: LocaleKeys.still_confused_download_this_e_book,
            style: AppTextStyle.poppinsWhiteW700F16,
          )..modifyStyle(
                modifiedStyle: TextStyle(
              fontSize: 12.sp,
            )),
          Spacer(),
          IconWidget(
            iconConfig: IconConfig(
              name: AppIcons.downloadIcon,
            ),
          ),
        ],
      ),
    );
  }
}
