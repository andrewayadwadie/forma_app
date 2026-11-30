import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';

class NextUpWidget extends StatelessWidget {
  const NextUpWidget({super.key, required this.name, required this.repCount});
  final String name;
  final String repCount;
  @override
  Widget build(BuildContext context) {
    return PositionedDirectional(
      end: 16.w,
      start: 16.w,
      bottom: 235.h,
      child: Container(
        alignment: Alignment.center,
        height: 88.h,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey700, width: 3),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 17, vertical: 8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    image: DecorationImage(
                      image: NetworkImage(
                          "https://images.unsplash.com/photo-1609899464726-209befaac5bc?q=80&w=1374&auto=format&fit=crop&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Icon(
                    Icons.info_outlined,
                    color: AppColors.white,
                    size: 25.sp,
                  )),
            ),
            Expanded(
              flex: 2,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppText(
                        title: LocaleKeys.upNext,
                        style: AppTextStyle.interWhiteW500F14)
                      ..modifyStyle(
                        modifiedStyle: TextStyle(
                          color: AppColors.dimGrey,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    AppText(
                        title: name, style: AppTextStyle.poppinsWhiteW800F14)
                      ..modifyStyle(
                        modifiedStyle: TextStyle(
                          color: AppColors.white,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    AppText(
                        title: repCount, style: AppTextStyle.interWhiteW500F14)
                      ..modifyStyle(
                        modifiedStyle: TextStyle(
                          color: AppColors.dimGrey,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
