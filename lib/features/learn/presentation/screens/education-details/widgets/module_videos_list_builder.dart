import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../data/models/module_model.dart';

import '../../../../../../core/constants/app_icons.dart';
import '../../../../../../core/router/router.dart';
import '../../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../../core/shared_widgets/media/rounded_image.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/theme/app_colors.dart';

class ModuleVideosListBuilder extends StatelessWidget {
  const ModuleVideosListBuilder({super.key, required this.videosList});
  final List<ModuleVideoModel> videosList;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150.h,
      alignment: Alignment.center,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemCount: videosList.length,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return ModuleVideoItemBuilder(
              module: videosList[index],
            );
          }),
    );
  }
}

class ModuleVideoItemBuilder extends StatelessWidget {
  const ModuleVideoItemBuilder({super.key, required this.module});
  final ModuleVideoModel module;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.router.push(EducationVideosListPlayerRoute(module: module)),
      child: Container(
        margin: EdgeInsetsDirectional.only(end: 10.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: 180.w,
                  height: 65.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black
                            .withValues(alpha: 0.0), // Transparent black (0%)
                        Colors.black.withValues(
                            alpha: 0.6), // Semi-transparent black (60%)
                      ],
                      stops: [0.0, 1.0], // Gradient stops
                    ),
                    borderRadius: BorderRadiusDirectional.only(
                      topEnd: Radius.circular(8.r),
                      topStart: Radius.circular(8.r),
                    ),
                    border: Border.all(
                      color: Colors.white, // Border color (white in this case)
                      width: 2, // Border width
                    ),
                  ),
                  child: RoundedCachedImage(
                    model: RoundedCachedImageModel(
                        width: 180.w,
                        height: 65.h,
                        boxFit: BoxFit.fitHeight,
                        url: module.image),
                  ),
                ),
                PositionedDirectional(
                  bottom: 5.h,
                  end: 20.w,
                  child: Container(
                    width: 34.w,
                    height: 22.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: AppColors.black.withValues(alpha: 0.6),
                    ),
                    alignment: Alignment.center,
                    child: AppText(
                        title: "05:34", style: AppTextStyle.interWhiteW700F8),
                  ),
                ),
                PositionedDirectional(
                  top: 5.h,
                  end: 20.w,
                  child: Container(
                      width: 34.w,
                      height: 22.h,
                      alignment: Alignment.center,
                      child: IconWidget(
                        iconConfig: IconConfig(name: AppIcons.favIcon),
                      )),
                ),
              ],
            ),
            Container(
              width: 180.w,
              margin: EdgeInsets.only(bottom: 10.h),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.w),
              decoration: BoxDecoration(
                  color: AppColors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x1A000000),
                      offset: Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: 0,
                    ),
                  ],
                  borderRadius: BorderRadiusDirectional.only(
                    bottomEnd: Radius.circular(8.r),
                    bottomStart: Radius.circular(8.r),
                  )),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: RoundedCachedImage(
                  model: RoundedCachedImageModel(
                    width: 30.w,
                    height: 65.h,
                    boxFit: BoxFit.fitHeight,
                    isCircle: true,
                    url: module.avatarUrl ?? "",
                  ),
                ),
                title: AppText(
                  title: module.title ?? "",
                  style: AppTextStyle.poppinsBlack80W400F8,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
