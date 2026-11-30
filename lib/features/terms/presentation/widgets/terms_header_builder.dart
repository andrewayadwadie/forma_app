import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../generated/translations.g.dart';

class TermsHeaderBuilder extends StatelessWidget {
  const TermsHeaderBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 345.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Color(0xffCCCCCC),
        ),
      ),
      padding: EdgeInsets.all(10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
              title: LocaleKeys.hello_there,
              style: AppTextStyle.poppinsBlackW400F22),
          AppText(
              title: LocaleKeys.before_create_account_desc,
              style: AppTextStyle.poppinsBlackW400F14)
            ..modifyStyle(
                modifiedStyle:
                    TextStyle(color: Colors.black.withValues(alpha: 0.4))),
        ],
      ),
    );
  }
}
