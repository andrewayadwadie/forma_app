import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../bloc/unsubscribe_program_bloc.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class DescriptionBuilder extends StatelessWidget {
  const DescriptionBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<UnsubscribeProgramBloc, UnsubscribeProgramState,
        String?>(
      selector: (state) {
        return state.programDetails?.description;
      },
      builder: (context, state) {
        return Container(
          width: MediaQuery.sizeOf(context).width,
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              AppText.full(
                title: LocaleKeys.description,
                style: AppTextStyle.poppinsWhiteW600F20,
                textAlign: TextAlign.start,
              ),
              Gap(10.h),
              AppText.full(
                title: state ?? "",
                style: AppTextStyle.interBodyTextColorW400F14,
                textAlign: TextAlign.start,
              ),
            ],
          ),
        );
      },
    );
  }
}
