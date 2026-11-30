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

class WeightSelector extends StatelessWidget {
  const WeightSelector(
      {super.key, required this.onValueChanged, required this.value});
  final double value;
  final Function(dynamic) onValueChanged;
  @override
  Widget build(BuildContext context) {
    return WheelSlider(
      totalCount: 500,
      initValue: value,
      horizontalListHeight: MediaQuery.sizeOf(context).height * 0.2,
      scrollPhysics: const BouncingScrollPhysics(),
      pointerPositinFromStart: null,
      pointerPositinFromTop: 10.h,
      showPointer: true,
      itemSize: 21,
      lineColor: Colors.white,
      barUIBuilder: (totalCount, horizontal, lineColor, num interval) {
        return List.generate(
          totalCount + 1,
          (index) => Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 2),
                height: horizontal
                    ? multipleOfFive(index * (interval))
                        ? 60
                        : 24
                    : 1.5,
                width: multipleOfFive(index * (interval)) ? 4 : 2,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.grey.shade600,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              Visibility(
                  visible: multipleOfFive(index * (interval)),
                  child: Container(
                    margin: EdgeInsets.only(top: 10.h),
                    child: Text(index.toString(),
                        maxLines: 1,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        )),
                  ))
            ],
          ),
        );
      },
      customPointer: Container(
        height: 116.h,
        margin: EdgeInsets.symmetric(horizontal: 10.w),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(8.r),
        ),
        width: 10.w,
      ),
      onValueChanged: (val) {
        onValueChanged(val.toDouble());
      },
      hapticFeedbackType: HapticFeedbackType.vibrate,
    );
  }
}
