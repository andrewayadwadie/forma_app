import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'widgets/how_to_take_photo_app_bar_builder.dart';
import '../../../video-player/video_player_screen.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/theme/app_colors.dart';

@RoutePage()
class HowToTakePhotoScreen extends StatelessWidget {
  const HowToTakePhotoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: HowToTakePhotoAppBarBuilder(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconWidget(
            iconConfig: IconConfig(
              name: AppIcons.infoIcon,
              height: 45.w,
              width: 35.w,
            ),
          ),
          Gap(10.h),
          AppText(
            title: LocaleKeys.how_to_take_a_photo,
            style: AppTextStyle.poppinsWhiteW800F24,
          ),
          Gap(10.h),
          VideoPlayerScreen(
            videoUrl:
                "https://videos.pexels.com/video-files/2785536/2785536-uhd_1440_2560_25fps.mp4",
            isFullScreen: false,
            height: MediaQuery.sizeOf(context).height * 0.75,
          ),
        ],
      ),
    );
  }
}
