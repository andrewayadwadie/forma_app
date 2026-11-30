import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/theme/app_colors.dart';
import 'package:wheel_slider/wheel_slider.dart';

bool multipleOfFive(num n) {
  while (n > 0) {
    n = n - 5;
  }
  if (n == 0) {
    return true;
  }
  return false;
}

class HeightSelector extends StatelessWidget {
  const HeightSelector(
      {super.key, required this.onValueChanged, required this.value});
  final double value;
  final Function(dynamic) onValueChanged;
  @override
  Widget build(BuildContext context) {
    return WheelSlider(
      totalCount: 500,
      initValue: value,
      verticalListHeight: 400.h,
      verticalListWidth: 160.w,
      scrollPhysics: const BouncingScrollPhysics(),
      showPointer: true,
      pointerPositinFromStart: -20.w,
      pointerPositinFromTop: null,
      horizontal: false,
      listWidth: 130.w,
      lineColor: Colors.white,
      barUIBuilder: (totalCount, horizontal, lineColor, num interval) {
        return List.generate(
          totalCount + 1,
          (index) => Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 2),
                width: multipleOfFive(index * (interval)) ? 70 : 24,
                height: multipleOfFive(index * (interval)) ? 10 : 2,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.grey.shade600,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              Visibility(
                  visible: multipleOfFive(index * (interval)),
                  child: Container(
                    height: 10,
                    alignment: Alignment.topLeft,
                    margin: EdgeInsetsDirectional.only(start: 10.w),
                    child: Text(index.toString(),
                        maxLines: 1,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          height: 1,
                        )),
                  ))
            ],
          ),
        );
      },
      customPointer: Container(
        height: 10.h,
        margin: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(8.r),
        ),
        width: 120.w,
      ),
      onValueChanged: (val) {
        onValueChanged(val.toDouble());
      },
      hapticFeedbackType: HapticFeedbackType.vibrate,
    );
  }
}
