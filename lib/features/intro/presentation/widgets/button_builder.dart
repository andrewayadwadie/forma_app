import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/terms_and_conditions_text_builder.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/router/router.dart';

class ButtonBuilder extends StatelessWidget {
  const ButtonBuilder({super.key, required this.setter});
  final Function setter;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withValues(alpha: 0.6),
              Colors.white.withValues(alpha: 0.2),
            ],
            stops: [0.0, 0.7706],
          ),
        ),
        height: 255.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            Spacer(flex: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AppButton.basic(
                    appButtonConfig: AppButtonConfig(
                      padding: EdgeInsets.zero,
                      borderRadius: 100,
                    ),
                    onTap: () {
                      context.router.push(GetStartRoute());
                    },
                    title: LocaleKeys.get_started),
                AppButton.icon(
                  iconConfig: IconConfig(name: AppIcons.globalIcon),
                  appButtonConfig: AppButtonConfig(
                    padding: EdgeInsets.zero,
                    borderRadius: 100,
                    width: 50.w,
                    height: 50.w,
                  ),
                  onTap: () {
                    getIt.get<SecureStorage>().toggleLocal(context);
                    setter();
                  },
                ),
              ],
            ),
            Spacer(flex: 2),
            TermsAndConditionsTextBuilder(),
            Gap(10.h),
            Spacer(flex: 1),
          ],
        ),
      ),
    );
  }
}
