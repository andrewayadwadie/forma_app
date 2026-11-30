import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';

class SetTitle extends StatelessWidget {
  const SetTitle(
      {super.key,
      required this.setNumber,
      required this.totalNumberOfSets,
      required this.title});
  final int setNumber;
  final int totalNumberOfSets;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          title: "${tr(LocaleKeys.set)} $setNumber of $totalNumberOfSets",
          style: AppTextStyle.interWhiteW500F14,
        ),
        Gap(5.h),
        AppText(
          title: title,
          style: AppTextStyle.interWhiteW800F12,
        ),
      ],
    );
  }
}
