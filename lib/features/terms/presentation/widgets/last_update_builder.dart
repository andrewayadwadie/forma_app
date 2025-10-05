import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../generated/translations.g.dart';

class LastUpdateBuilder extends StatelessWidget {
  const LastUpdateBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
              title: LocaleKeys.terms_conditions_pp,
              style: AppTextStyle.poppinsBlackW500F16),
          AppText(
              title: "${tr(LocaleKeys.last_updated)} 1/1/2025",
              style: AppTextStyle.poppinsBlackW400F14)
            ..modifyStyle(
                modifiedStyle:
                    TextStyle(color: Colors.black.withValues(alpha: 0.4))),
        ],
      ),
    );
  }
}
