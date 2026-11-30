import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app-bars/defualt_app_bar.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class ComareProgressAppBarBuilder extends StatelessWidget
    implements PreferredSizeWidget {
  const ComareProgressAppBarBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultAppBar(
      title: LocaleKeys.compare_progress,
      leadingWidth: 70.w,
      onBackBuilder: GestureDetector(
        onTap: () {
          context.maybePop();
        },
        child: Row(
          children: [
            Gap(10.w),
            RotatedBox(
              quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
              child: IconWidget(
                iconConfig: IconConfig(
                    name: AppIcons.iosArrowBackIcon,
                    width: 15.w,
                    height: 15.w,
                    onTap: () => context.maybePop()),
              ),
            ),
            Gap(3.w),
            AppText(
              title: LocaleKeys.back,
              style: AppTextStyle.interBlueW400F15,
            ),
          ],
        ),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(60.h);
}
