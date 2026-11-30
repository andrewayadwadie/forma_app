import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import 'package:gap/gap.dart';

import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../generated/translations.g.dart';
import '../../../workout/data/models/note-model/note_model.dart';

class NotesListBuilder extends StatelessWidget {
  const NotesListBuilder({super.key, required this.notes});
  final List<NoteModel> notes;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
              title: LocaleKeys.workout_notes,
              style: AppTextStyle.interWhiteW700F18),
          Gap(10.h),
          ListView.builder(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: notes.length,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                    border: Border.all(
                  color: AppColors.grey800,
                )),
                padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 16.w, vertical: 8.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 22.w,
                      height: 22.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.bottomNavBorderColor,
                          )),
                      child: AppText(
                        title: ((index + 1)).toString(),
                        style: AppTextStyle.interBodyTextColoW500F12,
                      ),
                    ),
                    Gap(10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          title: LocaleKeys.note,
                          style: AppTextStyle.interTitleTextColorW700F14,
                        ),
                        Gap(4.h),
                        SizedBox(
                          width: 280.w,
                          child: AppText(
                            title: notes[index].note ?? "",
                            style: AppTextStyle.interBodyTextColorW400F14,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
