import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../core/theme/app_colors.dart';
import '../../../../data/models/module_model.dart';
import '../../module-story/widgets/module_status_bar_builder.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../generated/translations.g.dart';
import '../../../widgets/unlock_for_full_access.dart';
import '../bloc/education_details_bloc.dart';
import 'module_videos_list_builder.dart';

class EducationModulesListBuilder extends StatelessWidget {
  const EducationModulesListBuilder({super.key, required this.fullAccess});
  final bool fullAccess;

  List<ModuleModel> itemsList(List<ModuleModel> list) {
    if (list.isEmpty) return [];
    return fullAccess ? list : [list[0]];
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<EducationDetailsBloc, EducationDetailsState,
        List<ModuleModel>>(
      selector: (state) {
        return state.modules;
      },
      builder: (context, state) {
        return Column(
          children: [
            SizedBox(
              height:
                  fullAccess ? MediaQuery.sizeOf(context).height * 0.65 : 300.h,
              child: ListView.builder(
                  itemCount: itemsList(state).length,
                  shrinkWrap: true,
                  physics:
                      fullAccess ? null : const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final ModuleModel model = itemsList(state)[index];
                    return SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text:
                                      "${tr(LocaleKeys.module)} ${index + 1} : ",
                                  style: GoogleFonts.poppins(
                                      color: AppColors.black,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500),
                                ),
                                TextSpan(
                                  text: model.title,
                                  style: GoogleFonts.poppins(
                                      color: AppColors.black,
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400),
                                ),
                              ],
                            ),
                          ),
                          AppText(
                            title:
                                "${model.videosList.length} ${tr(LocaleKeys.videos)}",
                            style: AppTextStyle.poppinsBlackW400F14,
                          )..modifyStyle(
                              modifiedStyle: TextStyle(
                                color: AppColors.black.withValues(alpha: 0.4),
                              ),
                            ),
                          Gap(5.h),
                          ModuleStatusBarBuilder(
                              storiesList: model.storiesList),
                          Gap(10.h),
                          ModuleVideosListBuilder(
                              videosList: state[index].videosList),
                        ],
                      ),
                    );
                  }),
            ),
            if (!fullAccess) UnlockForFullAccess(),
          ],
        );
      },
    );
  }
}
