import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/shared_widgets/loading_widget.dart';
import 'widgets/description_builder.dart';
import 'widgets/program_header_builder.dart';

import '../../../../core/enums/request_state.dart';
import '../../../../core/theme/app_colors.dart';
import 'bloc/unsubscribe_program_bloc.dart';
import 'widgets/buttons_bar_builder.dart';
import 'widgets/faq_builder.dart';
import 'widgets/target_muscles_builder.dart';

@RoutePage()
class UnSubscribeProgramDetailsScreen extends StatelessWidget {
  const UnSubscribeProgramDetailsScreen(
      {super.key, this.gym = true, required this.id});
  final bool gym;
  final String id;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<UnsubscribeProgramBloc>()
        ..add(UnsubscribeProgramEvent.started(id, gym)),
      child: BlocBuilder<UnsubscribeProgramBloc, UnsubscribeProgramState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.black,
            body: state.requestState == RequestState.loading
                ? const Center(child: LoadingWidget())
                : state.requestState == RequestState.error
                    ? Center(
                        child: Text(state.errorMsg ?? ""),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          children: [
                            ProgramHeaderBuilder(),
                            DescriptionBuilder(),
                            TargetMusclesBarBuilder(),
                            FaqBuilder(),
                          ],
                        ),
                      ),
            bottomNavigationBar: ProgramDetailsButtonsBarBuilder(),
          );
        },
      ),
    );
  }
}
