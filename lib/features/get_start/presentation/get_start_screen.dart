import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_images.dart';
import '../../../core/theme/app_colors.dart';
import 'widgets/get_started_button_builder.dart';
import 'widgets/get_started_header.dart';

@RoutePage()
class GetStartScreen extends StatelessWidget {
  const GetStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white.withValues(alpha: 0.2),
      body: Stack(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
          ),
          GetStartedHeader(),
          GetStartedButtonBuilder(),
          Positioned(
            top: 280.h,
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: Image.asset(
                AppImages.getStartBanner,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
