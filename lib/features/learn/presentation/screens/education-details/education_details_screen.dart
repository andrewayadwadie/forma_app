import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/di/injection.dart';
import '../../../../../core/enums/request_state.dart';
import '../../../../../core/shared_widgets/loading_widget.dart';
import '../../../../../core/theme/app_colors.dart';
import 'widgets/education_details_header_builder.dart';
import 'package:gap/gap.dart';

import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../generated/translations.g.dart';
import 'bloc/education_details_bloc.dart';
import 'widgets/education_modules_list_builder.dart';

@RoutePage()
class EducationDetailsScreen extends StatelessWidget {
  const EducationDetailsScreen({super.key, required this.fullAccess});
  final bool fullAccess;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<EducationDetailsBloc>()
        ..add(EducationDetailsEvent.started()),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: AppText(
            title: LocaleKeys.education,
            style: AppTextStyle.poppinsBlackW800F24,
          ),
        ),
        body: BlocBuilder<EducationDetailsBloc, EducationDetailsState>(
          builder: (context, state) {
            if (state.requestState == RequestState.loading) {
              return LoadingWidget();
            } else if (state.requestState == RequestState.error &&
                context.read<EducationDetailsBloc>().state.errorMsg != null) {
              return Center(
                child: Text(
                    context.read<EducationDetailsBloc>().state.errorMsg ?? ""),
              );
            }
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(children: [
                EducationDetailsHeaderBuilder(fullAccess: fullAccess),
                Gap(12.h),
                AppText(
                  title:
                      "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum.",
                  style: AppTextStyle.poppinsBlackW400F14,
                )..modifyStyle(
                    modifiedStyle: TextStyle(
                      color: AppColors.black.withValues(
                        alpha: 0.6,
                      ),
                    ),
                  ),
                Gap(20.h),
                EducationModulesListBuilder(fullAccess: fullAccess),
              ]),
            );
          },
        ),
      ),
    );
  }
}
