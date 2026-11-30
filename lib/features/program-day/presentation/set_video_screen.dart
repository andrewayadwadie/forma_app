import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/shared_widgets/app_button/app_button.dart';
import '../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../core/shared_widgets/text/app_text.dart';
import '../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../core/theme/app_colors.dart';
import '../../video-player/video_player_screen.dart';
import '../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

@RoutePage()
class SetVideoScreen extends StatelessWidget {
  const SetVideoScreen(
      {super.key, required this.videoUrl, this.instructionList = const []});
  final String? videoUrl;
  final List<String> instructionList;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          VideoPlayerScreen(
            videoUrl: videoUrl!,
            isFullScreen: true,
          ),
          PositionedDirectional(
              end: 10.w,
              top: 60.h,
              child: Container(
                width: 67.w,
                height: 35.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(30.r)),
                child: GestureDetector(
                  onTap: () => context.router.maybePop(),
                  child: AppText(
                    title: LocaleKeys.done,
                    style: AppTextStyle.interWhiteW700F14,
                  ),
                ),
              )),
          PositionedDirectional(
              end: 10.w,
              start: 10.w,
              bottom: 60.h,
              child: Container(
                width: 67.w,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(30.r)),
                child: GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                        context: context,
                        enableDrag: true,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (ctx) {
                          return AnimatedPadding(
                            padding: EdgeInsets.only(
                                bottom:
                                    MediaQuery.of(context).viewInsets.bottom),
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                            child: Container(
                              width: MediaQuery.sizeOf(context).width,
                              height: MediaQuery.sizeOf(context).height * 0.8,
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              decoration: BoxDecoration(
                                color: AppColors.black.withValues(alpha: 0.5),
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(16)),
                              ),
                              child: Column(
                                children: [
                                  Gap(20.h),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      AppText(
                                        title: LocaleKeys.instructions,
                                        style: AppTextStyle.poppinsWhiteW800F14,
                                      ),
                                      Container(
                                        width: 40.w,
                                        height: 40.w,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Color(0xffFE12AC)
                                              .withValues(alpha: 0.2),
                                        ),
                                        child: IconWidget(
                                            iconConfig: IconConfig(
                                                onTap: () => context.router
                                                    .maybePopTop(),
                                                name:
                                                    AppIcons.arrowDownwardIcon,
                                                padding: EdgeInsets.all(8))),
                                      ),
                                    ],
                                  ),
                                  Gap(20.h),
                                  Expanded(
                                    child: ListView.builder(
                                        itemCount: instructionList.length,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          if (instructionList.isNotEmpty) {
                                            return InstructionItemBuilder(
                                              index: index,
                                              title: instructionList[index],
                                            );
                                          } else {
                                            return InstructionItemBuilder(
                                              index: index,
                                            );
                                          }
                                        }),
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppText(
                        title: LocaleKeys.instructions,
                        style: AppTextStyle.poppinsWhiteW800F14,
                      ),
                      Container(
                        width: 50.w,
                        height: 50.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xffFE12AC).withValues(alpha: 0.2),
                        ),
                        child: IconWidget(
                            iconConfig: IconConfig(
                                name: AppIcons.arrowUpwarIcon,
                                padding: EdgeInsets.all(8))),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}

class InstructionItemBuilder extends StatelessWidget {
  const InstructionItemBuilder(
      {super.key, required this.index, this.title = ""});
  final int index;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            title: "${index + 1}. ",
            style: AppTextStyle.interGray200W400F14,
          ),
          SizedBox(
            width: 320.w,
            child: AppText(
              title: title,
              style: AppTextStyle.interGray200W400F14,
            )..modifyStyle(
                modifiedStyle: TextStyle(
                    fontWeight: FontWeight.w300, color: Color(0xffD7D7D7))),
          ),
        ],
      ),
    );
  }
}
