import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../constants/app_icons.dart';
import '../app_button/app_button.dart';
import '../text/app_text_style_enum.dart';
import '../../theme/app_colors.dart';
import '../../../generated/translations.g.dart';
import 'package:gap/gap.dart';
import 'package:gif/gif.dart';

import '../../constants/app_images.dart';
import '../text/app_text.dart';

@RoutePage()
class NoConnectionScreen extends StatefulWidget {
  const NoConnectionScreen({super.key});

  @override
  State<NoConnectionScreen> createState() => _NoConnectionScreenState();
}

class _NoConnectionScreenState extends State<NoConnectionScreen>
    with TickerProviderStateMixin {
  late GifController _gifController;

  @override
  void initState() {
    _gifController = GifController(vsync: this);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Gap(MediaQuery.of(context).size.height * 0.2),
            SvgPicture.asset(
              AppImages.logo,
              width: 140.w,
              colorFilter:
                  const ColorFilter.mode(Colors.black, BlendMode.srcIn),
              height: 30.h,
            ),
            Gif(
              controller: _gifController,
              image: AssetImage(AppIcons.gifCloseIcon),
              autostart: Autostart.once,
            ),
            AppText(
              title: LocaleKeys.lose_connection,
              style: AppTextStyle.poppinsBlackW900F28,
            ),
            Gap(12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 50.w),
              child: AppText.full(
                title: LocaleKeys.lose_connection_desc,
                style: AppTextStyle.interBlackW400F14,
                textAlign: TextAlign.center,
              )..modifyStyle(
                  modifiedStyle:
                      TextStyle(color: Colors.black.withValues(alpha: 0.4))),
            ),
            Gap(12.h),
            AppButton.basic(
              onTap: () {},
              title: LocaleKeys.try_again,
            ),
            Gap(12.h),
            AppButton.icon(
              iconConfig: IconConfig(
                name: AppIcons.arrowBackIcon,
                color: AppColors.primaryColor,
              ),
              appButtonConfig: AppButtonConfig(
                elevation: 0,
                backgroundColor: Colors.white,
                textStyle: AppTextStyle.interPrimaryW400F17,
              ),
              onTap: () {
                context.router.maybePop();
              },
              title: LocaleKeys.go_back,
            ),
          ],
        ),
      ),
    );
  }
}
