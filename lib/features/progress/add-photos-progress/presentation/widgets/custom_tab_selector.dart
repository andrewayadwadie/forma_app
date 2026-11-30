import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../bloc/add_photo_progress_bloc.dart';
import '../../../../../generated/translations.g.dart';

class CustomTabSelector extends StatelessWidget {
  const CustomTabSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AddPhotoProgressBloc, AddPhotoProgressState, int>(
      selector: (state) {
        return state.activeImageIndex;
      },
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(16.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(3, (index) {
              return GestureDetector(
                onTap: () => context
                    .read<AddPhotoProgressBloc>()
                    .add(AddPhotoProgressEvent.selectImageIndex(index)),
                child: Container(
                  width: 108.w,
                  height: 45.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: index == state
                        ? Color(0xffFE12AC).withValues(alpha: 0.3)
                        : Colors.transparent,
                  ),
                  child: AppText(
                    title: tr(index == 0
                        ? LocaleKeys.front
                        : index == 1
                            ? LocaleKeys.side
                            : LocaleKeys.back),
                    style: index == state
                        ? AppTextStyle.poppinsWhiteW600F16
                        : AppTextStyle.poppinsWhiteW300F16,
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
