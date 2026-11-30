import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_images.dart';

class FormChallengesBuilder extends StatelessWidget {
  const FormChallengesBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130.h,
      width: MediaQuery.sizeOf(context).width,
      margin: EdgeInsets.only(top: 20.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15.r),
        image: DecorationImage(
          fit: BoxFit.fitWidth,
          image: AssetImage(AppImages.formaChallenges),
        ),
      ),
    );
  }
}
