import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../bloc/preview_program_bloc.dart';

class OverViewBuilder extends StatelessWidget {
  const OverViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      width: MediaQuery.sizeOf(context).width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          AppText(
            title: LocaleKeys.overview,
            style: AppTextStyle.poppinsWhiteW600F20,
          ),
          Gap(10.h),
          AppText(
            title:
                context.read<PreviewProgramBloc>().state.program?.description ??
                    "",
            style: AppTextStyle.interBodyTextColorW400F14,
          ),
        ],
      ),
    );
  }
}
