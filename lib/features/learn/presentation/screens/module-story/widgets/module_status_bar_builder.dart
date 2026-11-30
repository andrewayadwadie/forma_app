import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';

import '../../../../../../core/router/router.dart';
import '../../../../data/models/module_model.dart';

class ModuleStatusBarBuilder extends StatelessWidget {
  const ModuleStatusBarBuilder({super.key, required this.storiesList});
  final List<ModuleStoryModel> storiesList;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 100.h,
      child: ListView.builder(
          itemCount: storiesList.length,
          shrinkWrap: true,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return StatusCard(
              isSeen: index % 2 == 0,
              story: storiesList[index],
            );
          }),
    );
  }
}

class StatusCard extends StatelessWidget {
  const StatusCard({super.key, required this.story, required this.isSeen});
  final bool isSeen;
  final ModuleStoryModel story;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60.w,
      margin: EdgeInsetsDirectional.only(end: 10.w),
      child: Column(
        children: [
          // Outer Container with Gradient Border
          GestureDetector(
            onTap: () =>
                context.router.push(ModuleStoryDetailRoute(story: story)),
            child: Container(
              width: 60.w,
              height: 60.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSeen ? null : AppColors.grey400,
                gradient: isSeen
                    ? LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFFD300C5), // #D300C5
                          Color(0xFFFF0764), // #FF0764
                          Color(0xFFFF7B01), // #FF7B01
                          Color(0xFFFFC700), // #FFC700
                        ],
                        stops: [0.0, 0.35, 0.65, 1.0],
                      )
                    : null,
              ),
              child: Container(
                // White Border Container
                margin: EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Container(
                  // Inner Container with Image
                  margin: EdgeInsets.all(2), // Optional spacing for the image
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: NetworkImage(story.thumbal ?? ""),
                      fit: BoxFit.fill, // Ensures the image fills the circle
                    ),
                  ),
                ),
              ),
            ),
          ),

          AppText.full(
            title: story.text ?? "",
            style: AppTextStyle.poppinsBlackW400F14,
            maxLines: 1,
          )..modifyStyle(
                modifiedStyle: TextStyle(
              color: AppColors.black.withValues(alpha: 0.4),
              overflow: TextOverflow.ellipsis,
            )),
        ],
      ),
    );
  }
}
