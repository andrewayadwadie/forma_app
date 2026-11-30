import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wheel_slider/wheel_slider.dart';

import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';

class AgeSelector extends StatefulWidget {
  const AgeSelector({
    super.key,
    this.maxYear = 100,
    this.selectedYear = 18,
    required this.onSelect,
  });
  final int maxYear;
  final int selectedYear;
  final Function(int selectedYear) onSelect;

  @override
  State<AgeSelector> createState() => _AgeSelectorState();
}

class _AgeSelectorState extends State<AgeSelector> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width,
      height: 400.h,
      child: WheelSlider.customWidget(
        horizontal: false,
        totalCount: widget.maxYear,
        initValue: widget.selectedYear,
        isInfinite: false,
        scrollPhysics: const BouncingScrollPhysics(),
        onValueChanged: (val) {
          widget.onSelect(val);
        },
        hapticFeedbackType: HapticFeedbackType.vibrate,
        showPointer: false,
        itemSize: 190.w,
        listWidth: MediaQuery.sizeOf(context).width,
        listHeight: 400.h,
        children: List.generate(
          widget.maxYear,
          (index) => Container(
            margin: EdgeInsets.symmetric(vertical: 5.h),
            alignment: Alignment.center,
            width: 300.w,
            decoration: BoxDecoration(
              color: index == widget.selectedYear ? Color(0xffD10568) : null,
              borderRadius: BorderRadius.circular(48.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: AppText(
              title: "${index + 1}",
              style: index == widget.selectedYear
                  ? AppTextStyle.wrokSansWhiteW800F128
                  : AppTextStyle.wrokSansGrey300W700F60,
            ),
          ),
        ),
      ),
    );
  }
}
