import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';

import '../../../../../core/constants/app_icons.dart';

class SocialItemBuilderBar extends StatelessWidget {
  const SocialItemBuilderBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 65.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconWidget(
            iconConfig: IconConfig(
              name: AppIcons.instagramIcon,
            ),
          ),
          IconWidget(
            iconConfig: IconConfig(
              name: AppIcons.facebookIcon,
            ),
          ),
          IconWidget(
            iconConfig: IconConfig(
              name: AppIcons.tiktokIcon,
            ),
          ),
          IconWidget(
            iconConfig: IconConfig(
              name: AppIcons.youtubeIcon,
            ),
          ),
          IconWidget(
            iconConfig: IconConfig(
              name: AppIcons.xIcon,
            ),
          ),
        ],
      ),
    );
  }
}
