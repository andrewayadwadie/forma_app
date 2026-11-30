import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'info_card.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import '../../../../forma/data/models/program-model/program_model.dart';
import '../../../../video-player/video_player_screen.dart';
import '../bloc/unsubscribe_program_bloc.dart';

class ProgramHeaderBuilder extends StatefulWidget {
  const ProgramHeaderBuilder({super.key});

  @override
  State<ProgramHeaderBuilder> createState() => _ProgramHeaderBuilderState();
}

class _ProgramHeaderBuilderState extends State<ProgramHeaderBuilder> {
  bool _showViedo = false;

  @override
  void initState() {
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _showViedo = true;
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UnsubscribeProgramBloc, UnsubscribeProgramState>(
      builder: (context, state) {
        final ProgramModel? model = state.programDetails;
        if (model == null) {
          return SizedBox.shrink();
        }
        return Container(
          height: MediaQuery.sizeOf(context).height * 0.7,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 0.5,
              colors: [
                Color.fromRGBO(0, 0, 0, 0.05),
                Color.fromRGBO(0, 0, 0, 0.15),
              ],
              stops: [0.505, 1.0],
            ),
            image: _showViedo
                ? null
                : DecorationImage(
                    fit: BoxFit.cover,
                    onError: (ex, trace) {},
                    image: NetworkImage(
                      model.image!,
                    ),
                  ),
          ),
          child: SafeArea(
            child: Stack(
              children: [
                BackAndVideoTimeBuilder(showVideo: _showViedo),
                if ((state.gymVideo && model.gymVideo != null) ||
                    !state.gymVideo && model.homeVideo != null)
                  Visibility(
                    visible: _showViedo,
                    child: VideoPlayerScreen(
                      videoUrl:
                          state.gymVideo ? model.gymVideo! : model.homeVideo!,
                      isFullScreen: false,
                    ),
                  ),
                PositionedDirectional(
                  top: MediaQuery.sizeOf(context).height * 0.4,
                  start: 40.w,
                  child: IconWidget(
                    iconConfig: IconConfig(
                      name: AppIcons.waveIcon,
                      width: 300.w,
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: MediaQuery.sizeOf(context).height * 0.4,
                  child: Container(
                    width: MediaQuery.sizeOf(context).width,
                    height: MediaQuery.sizeOf(context).height * 0.4,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter, // Start at the top
                        end: Alignment.bottomCenter, // End at the bottom
                        colors: [
                          Colors.transparent, // rgba(0, 0, 0, 0)
                          Colors.black, // #000000
                        ],
                        stops: [0.1, 0.845], // Positions of colors
                      ),
                    ),
                    child: Column(
                      children: [
                        AppText.full(
                          title: model.name ?? "", // "Beach\n Body Blitz.",
                          style: AppTextStyle.poppinsWhiteW800F54,
                          textAlign: TextAlign.center,
                        )..modifyStyle(
                              modifiedStyle: TextStyle(
                            height: 1.2,
                          )),
                        Gap(5.h),
                        AppText.full(
                          title: model.description ?? "",
                          style: AppTextStyle.interWhiteW500F14,
                          textAlign: TextAlign.center,
                        )..modifyStyle(
                              modifiedStyle: TextStyle(
                            height: 1,
                          )),
                        Gap(50.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InfoCard(
                              icon: AppIcons.watchLaterIcon,
                              title:
                                  "${model.numberOfWeeks} ${tr(LocaleKeys.weeks)}",
                              subTitle: "Duration",
                            ),
                            InfoCard(
                              icon: AppIcons.runningIcon,
                              title: model.activeParts ?? "",
                              subTitle: "Active parts",
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class BackAndVideoTimeBuilder extends StatelessWidget {
  const BackAndVideoTimeBuilder({
    super.key,
    required this.showVideo,
  });
  final bool showVideo;
  Color get backButtonBackgroundColor =>
      Colors.transparent; //  showVideo ? Colors.transparent : AppColors.white;
  Color get backIconBackgroundColor => AppColors.white;
  // showVideo ? AppColors.white : AppColors.black;

  AppTextStyle get backButtonTextStyle => AppTextStyle.interWhiteW400F17;
  // showVideo
  //     ? AppTextStyle.interWhiteW400F17
  //     : AppTextStyle.interBlackW400F17;

  Color get videoTimeBackgroundColor => showVideo
      ? AppColors.white.withValues(alpha: 0.1)
      : AppColors.black.withValues(alpha: 0.1);

  AppTextStyle get videoTimeTextStyle => showVideo
      ? AppTextStyle.interWhiteW400F17
      : AppTextStyle.interBlackW700F14;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppButton.icon(
          iconConfig: IconConfig(
            name: AppIcons.iosArrowBackIcon,
            color: backIconBackgroundColor,
            quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
          ),
          appButtonConfig: AppButtonConfig(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 11.h),
            backgroundColor: backButtonBackgroundColor,
            elevation: 0,
            width: 80.w,
            textStyle: backButtonTextStyle,
          ),
          title: tr(LocaleKeys.back),
          onTap: () {
            context.router.maybePopTop();
          },
        ),
        Spacer(),
        Container(
          width: 75.w,
          height: 35.h,
          margin: EdgeInsetsDirectional.only(end: 14.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.r),
            color: videoTimeBackgroundColor,
          ),
          alignment: Alignment.center,
          child: AppText(
            title: "00:48",
            style: videoTimeTextStyle,
          )..modifyStyle(modifiedStyle: TextStyle(height: 2)),
        ),
      ],
    );
  }
}
