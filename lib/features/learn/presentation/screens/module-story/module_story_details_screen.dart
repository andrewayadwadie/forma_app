import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/theme/app_colors.dart';
import 'package:story_view/story_view.dart';

import '../../../data/models/module_model.dart';

@RoutePage()
class ModuleStoryDetailScreen extends StatefulWidget {
  const ModuleStoryDetailScreen({super.key, required this.story});
  final ModuleStoryModel story;

  @override
  State<ModuleStoryDetailScreen> createState() =>
      _ModuleStoryDetailScreenState();
}

class _ModuleStoryDetailScreenState extends State<ModuleStoryDetailScreen> {
  final StoryController controller = StoryController();
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          StoryView(
            controller: controller,
            storyItems: List.generate(widget.story.imagesUrl.length, (index) {
              return StoryItem.inlineImage(
                url: widget.story.imagesUrl[index],
                controller: controller,
                caption: Text(
                  widget.story.text ?? "",
                  style: TextStyle(
                    color: Colors.white,
                    backgroundColor: Colors.black54,
                    fontSize: 17,
                  ),
                ),
              );
            }),
            onStoryShow: (storyItem, index) {
              debugPrint("Showing a story");
            },
            onComplete: () {
              context.router.maybePop();
            },
            progressPosition: ProgressPosition.top,
            repeat: false,
            inline: true,
          ),
          PositionedDirectional(
            top: 70.h,
            end: 20.w,
            child: Container(
              width: 40.w,
              height: 40.w,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: AppColors.white.withValues(alpha: 0.1),
              ),
              child: IconWidget(
                  iconConfig: IconConfig(
                      name: AppIcons.closeIcon,
                      onTap: () => context.router.maybePop())),
            ),
          ),
        ],
      ),
    );
  }
}
