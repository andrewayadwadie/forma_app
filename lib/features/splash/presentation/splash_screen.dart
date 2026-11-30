import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/theme/app_colors.dart';
import 'package:network_logger/network_logger.dart';

import '../../../core/di/injection.dart';
import '../../../core/network/token_handler.dart';
import '../../../core/router/router.dart';
import '../../../core/storage/secure_storage.dart';
import '../../../core/storage/storage_keys.dart';

@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    if (kDebugMode) NetworkLoggerOverlay.attachTo(context);
    Future.delayed(Duration(seconds: 2), () async {
      _doRoute();
    });
    super.initState();
  }

  _doRoute() async {
    if ((await TokenHandler.getUserToken() != null &&
        await getIt.get<SecureStorage>().getValue(StorageKeys.userId) !=
            null)) {
      if (!mounted) return;
      context.router.replace(const BottomTabsRoute());
    } else {
      if (!mounted) return;
      context.router.replace(const IntroRoute());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Stack(children: [
        Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          alignment: Alignment.center,
          child: Hero(
            tag: "logo",
            child: SvgPicture.asset(
              AppImages.logo,
              width: 200.w,
              height: 36.h,
            ),
          ),
        ),
        Positioned(
          left: -30.w,
          child: SvgPicture.asset(
            AppImages.splashVector2,
            colorFilter:
                const ColorFilter.mode(Colors.white54, BlendMode.srcIn),
          ),
        ),
        Positioned(
          bottom: 0.h,
          right: -30.w,
          child: SvgPicture.asset(
            AppImages.splashVector1,
            colorFilter:
                const ColorFilter.mode(Colors.white54, BlendMode.srcIn),
          ),
        ),
        Positioned(
          bottom: 20.h,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Container(
              width: MediaQuery.of(context).size.width,
              alignment: Alignment.center,
              child: Text(
                "© 2024 forma co, All rights reserved.",
                style: TextStyle(color: AppColors.white),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        )
      ]),
    );
  }
}
