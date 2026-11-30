import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../data/models/tdee_model.dart';

import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../../../generated/translations.g.dart';

class MacrosBuilder extends StatelessWidget {
  const MacrosBuilder({
    super.key,
    required this.tdeeModel,
    required this.activeCarbLevelIndex,
  });
  final TdeeModel tdeeModel;
  final int activeCarbLevelIndex;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140.h,
      width: double.infinity,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return Container(
            //height: 150.h,
            width: 100.w,
            margin: EdgeInsetsDirectional.only(end: 16.w),
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 10.w),
            decoration: BoxDecoration(
              color: AppColors.grey600,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  title: index == 0
                      ? LocaleKeys.carbs
                      : index == 1
                          ? LocaleKeys.protein
                          : LocaleKeys.fat,
                  style: AppTextStyle.interGrey300W400F14,
                ),
                AppText(
                  title: getMacros(index),
                  style: AppTextStyle.interWhiteW800F36,
                ),
                AppText.full(
                  title: LocaleKeys.grams_per_day,
                  style: AppTextStyle.interGrey300W400F14,
                  maxLines: 1,
                )..modifyStyle(
                      modifiedStyle: TextStyle(
                    fontSize: 10.sp,
                  )),
              ],
            ),
          );
        },
        itemCount: 3,
      ),
    );
  }

  String getMacros(int index) {
    if (activeCarbLevelIndex == 0) {
      if (index == 0) {
        return ((tdeeModel.carbs ?? 0) * 0.4).toStringAsFixed(0);
      } else if (index == 1) {
        return ((tdeeModel.protein ?? 0)).toStringAsFixed(0);
      } else if (index == 2) {
        return ((tdeeModel.fat ?? 0) * 0.3).toStringAsFixed(0);
      }
    } else if (activeCarbLevelIndex == 1) {
      if (index == 0) {
        return ((tdeeModel.carbs ?? 0) * 0.5).toStringAsFixed(0);
      } else if (index == 1) {
        return ((tdeeModel.protein ?? 0)).toStringAsFixed(0);
      } else if (index == 2) {
        return ((tdeeModel.fat ?? 0) * 0.2).toStringAsFixed(0);
      }
    } else if (activeCarbLevelIndex == 2) {
      if (index == 0) {
        return ((tdeeModel.carbs ?? 0) * 0.2).toStringAsFixed(0);
      } else if (index == 1) {
        return ((tdeeModel.protein ?? 0)).toStringAsFixed(0);
      } else if (index == 2) {
        return ((tdeeModel.fat ?? 0) * 0.5).toStringAsFixed(0);
      }
    }
    return ' ';
  }
}
