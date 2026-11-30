import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../forma/data/models/targeted-muscles-model/targeted_muscles_model.dart';
import '../bloc/unsubscribe_program_bloc.dart';

class TargetMusclesBarBuilder extends StatelessWidget {
  const TargetMusclesBarBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<UnsubscribeProgramBloc, UnsubscribeProgramState,
        List<TargetedMuscleModel>>(
      selector: (state) {
        return state.programDetails?.targetedMuscles ?? [];
      },
      builder: (context, state) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              AppText(
                title: LocaleKeys.target_muscles,
                style: AppTextStyle.poppinsWhiteW600F20,
              ),
              Gap(10.h),
              Row(
                  children: List.generate(state.length, (index) {
                return TargetMuscleItemBuilder(
                  title: state[index].muscle ?? "",
                  percent: (state[index].percentage ?? 0).toInt(),
                );
              }))
            ],
          ),
        );
      },
    );
  }
}

class TargetMuscleItemBuilder extends StatelessWidget {
  const TargetMuscleItemBuilder({
    super.key,
    required this.percent,
    required this.title,
  });
  final String title;
  final int percent;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        children: [
          SizedBox(
            child: AppText(
              title: title,
              style: AppTextStyle.poppinsWhiteW300F12,
            ),
          ),
          AppText(
            title: "$percent%",
            style: AppTextStyle.poppinsWhiteW400F10,
          ),
        ],
      ),
    );
  }
}
