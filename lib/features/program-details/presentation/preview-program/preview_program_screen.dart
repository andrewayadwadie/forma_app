import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/enums/request_state.dart';
import '../../../../core/shared_widgets/loading_widget.dart';
import 'widgets/options_bar.dart';
import 'widgets/over_view_tap_builder.dart';
import 'package:gap/gap.dart';

import '../../../../core/theme/app_colors.dart';
import 'bloc/preview_program_bloc.dart';
import 'widgets/program_header_builder.dart';
import 'widgets/program_tap_builder.dart';

@RoutePage()
class PreviewProgramScreen extends StatelessWidget {
  const PreviewProgramScreen({super.key, required this.id, required this.gym});
  final String id;
  final bool gym;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) => getIt.get<PreviewProgramBloc>()
        ..add(PreviewProgramEvent.started(id, gym)),
      child: Scaffold(
        backgroundColor: AppColors.black,
        body: BlocBuilder<PreviewProgramBloc, PreviewProgramState>(
          builder: (context, state) {
            if (state.requestState == RequestState.loading) {
              return LoadingWidget();
            } else if (state.requestState == RequestState.error) {
              return Center(
                child: Text(state.errorMsg ?? ""),
              );
            }
            return SingleChildScrollView(
              child: Column(
                children: [
                  PreviewProgramHeaderBuilder(),
                  OptionsBar(),
                  Gap(20.h),
                  Visibility(
                      visible: state.activeIndex == 0,
                      child: OverViewTapBuilder()),
                  Visibility(
                    visible: state.activeIndex == 1,
                    child: ProgramTapBuilder(),
                  ),
                  Gap(20.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
