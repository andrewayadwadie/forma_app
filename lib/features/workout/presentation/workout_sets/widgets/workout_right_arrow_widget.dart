import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkoutRightArrowWidget extends StatelessWidget {
  const WorkoutRightArrowWidget({super.key, required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      end: 10.w,
      top: MediaQuery.of(context).size.height / 2 - 25.h,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 50.w,
          height: 50.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.arrow_forward_ios_outlined,
            color: Colors.white,
            size: 20.sp,
          ),
        ),
      ),
    );
  }
}
