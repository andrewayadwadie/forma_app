import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import 'package:gap/gap.dart';

import '../../../../../../core/router/router.dart';

class FaqVideosListBuilder extends StatelessWidget {
  const FaqVideosListBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        itemCount: 4,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.symmetric(vertical: 16.h),
            child: GestureDetector(
              onTap: () => context.router.push(VideoPlayerRoute(
                  videoUrl:
                      "https://videos.pexels.com/video-files/2785531/2785531-uhd_1440_2560_25fps.mp4",
                  isFullScreen: true)),
              child: Row(
                children: [
                  Container(
                    width: 100.w,
                    height: 100.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        image: DecorationImage(
                          colorFilter: ColorFilter.mode(
                            AppColors.black.withValues(alpha: 0.3),
                            BlendMode.darken,
                          ),
                          image: AssetImage(
                            AppTestImages.faqOne,
                          ),
                        )),
                    child: IconWidget(
                      iconConfig: IconConfig(
                        name: AppIcons.playIcon,
                      ),
                    ),
                  ),
                  Gap(20.w),
                  SizedBox(
                    width: 200.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          title: "Video title: Lorem Ipsum is simply dummy.",
                          style: AppTextStyle.poppinsWhiteW700F14,
                        ),
                        Gap(8.h),
                        AppText(
                          title: "15 sec . Rips 15",
                          style: AppTextStyle.poppinsWhiteW700F12,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }
}
