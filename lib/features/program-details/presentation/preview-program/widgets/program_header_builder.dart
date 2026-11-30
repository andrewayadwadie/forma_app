import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../video-player/video_player_screen.dart';
import '../bloc/preview_program_bloc.dart';

class PreviewProgramHeaderBuilder extends StatefulWidget {
  const PreviewProgramHeaderBuilder({super.key});

  @override
  State<PreviewProgramHeaderBuilder> createState() =>
      _PreviewProgramHeaderBuilderState();
}

class _PreviewProgramHeaderBuilderState
    extends State<PreviewProgramHeaderBuilder> {
  bool _showViedo = false;

  @override
  void initState() {
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        _showViedo = true;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PreviewProgramBloc, PreviewProgramState>(
        builder: (context, state) {
      return Container(
        height: MediaQuery.sizeOf(context).height * 0.8,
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
                    image: NetworkImage(
                      state.program?.image ?? "",
                    ))),
        child: SafeArea(
          child: Stack(
            children: [
              Visibility(
                visible: _showViedo,
                child: VideoPlayerScreen(
                  videoUrl: state.program?.homeVideo ?? "",
                  isFullScreen: false,
                ),
              ),
              BackAndVideoTimeBuilder(showVideo: _showViedo),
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
                      stops: [0.1, 0.8], // Positions of colors
                    ),
                  ),
                  child: Column(
                    children: [
                      AppText.full(
                        title: state.program?.name ?? "",
                        style: AppTextStyle.poppinsWhiteW800F54,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                      )..modifyStyle(
                            modifiedStyle: TextStyle(
                          height: 1.2,
                        )),
                      Gap(5.h),
                      AppText.full(
                        title: state.program?.description ?? "",
                        style: AppTextStyle.interWhiteW500F14,
                        textAlign: TextAlign.center,
                      )..modifyStyle(modifiedStyle: TextStyle(height: 1)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class BackAndVideoTimeBuilder extends StatelessWidget {
  const BackAndVideoTimeBuilder({
    super.key,
    required this.showVideo,
  });
  final bool showVideo;
  Color get backButtonBackgroundColor =>
      showVideo ? Colors.transparent : Colors.transparent;
  Color get backIconBackgroundColor =>
      showVideo ? AppColors.white : AppColors.black;

  AppTextStyle get backButtonTextStyle => showVideo
      ? AppTextStyle.interWhiteW400F17
      : AppTextStyle.interBlackW400F17;

  Color get videoTimeBackgroundColor => AppColors.white.withValues(alpha: 0.2);

  AppTextStyle get videoTimeTextStyle => AppTextStyle.interWhiteW400F17;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppButton.icon(
          iconConfig: IconConfig(
            name: AppIcons.iosArrowBackIcon,
            color: AppColors.white,
            quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
          ),
          appButtonConfig: AppButtonConfig(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 11.h),
            backgroundColor: backButtonBackgroundColor,
            elevation: 0,
            width: 30.w,
            textStyle: backButtonTextStyle,
          ),
          // title: tr(LocaleKeys.back),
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
        IconWidget(
            iconConfig: IconConfig(
          name: AppIcons.bookMarkIcon,
        )),
        Gap(14.w),
      ],
    );
  }
}
