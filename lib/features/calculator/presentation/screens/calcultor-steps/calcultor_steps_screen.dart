import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/di/injection.dart';
import '../../../../../core/enums/request_state.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/theme/app_colors.dart';

import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../generated/translations.g.dart';
import 'bloc/calcultor_steps_bloc.dart';
import 'widgets/steps_header.dart';

@RoutePage()
class CalcultorStepsScreen extends StatefulWidget {
  const CalcultorStepsScreen({super.key});

  @override
  State<CalcultorStepsScreen> createState() => _CalcultorStepsScreenState();
}

class _CalcultorStepsScreenState extends State<CalcultorStepsScreen> {
  TabsRouter? tabsRouter;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) => getIt.get<CalcultorStepsBloc>(),
      child: BlocListener<CalcultorStepsBloc, CalcultorStepsState>(
        listener: (c, state) {
          if (state.requestState == RequestState.loaded &&
              state.resultModel != null) {
            context.router
                .replace(CalcultorResultsRoute(tdeeModel: state.resultModel!));
          }
        },
        child: AutoTabsRouter(
          routes: [
            AgeStepRoute(),
            WeightStepRoute(),
            HeightStepRoute(),
            ActivityLevelStepRoute(),
            GoalStepRoute(),
          ],
          transitionBuilder: (cx, child, animation) => FadeTransition(
            opacity: animation,
            child: child,
          ),
          builder: (ctx, child) {
            tabsRouter = ctx.tabsRouter;

            return PopScope(
              canPop: tabsRouter?.activeIndex == 0,
              onPopInvokedWithResult: (didPop, resul) {
                if (!didPop) {
                  tabsRouter?.setActiveIndex(tabsRouter!.activeIndex - 1);
                }
              },
              child: Scaffold(
                backgroundColor: AppColors.black,
                appBar: StepsHeader(tabsRouter: tabsRouter),
                resizeToAvoidBottomInset: false,
                body: child,
                bottomNavigationBar: AppButton.basic(
                  appButtonConfig: AppButtonConfig(
                    borderRadius: 20.r,
                    width: MediaQuery.sizeOf(context).width,
                    margin: EdgeInsets.symmetric(horizontal: 10.w),
                  ),
                  onTap: () {
                    int currentIndex = tabsRouter?.activeIndex ?? 0;
                    if (currentIndex < 4) {
                      tabsRouter?.setActiveIndex(currentIndex + 1);
                    } else {
                      ctx
                          .read<CalcultorStepsBloc>()
                          .add(const CalcultorStepsEvent.submit());
                    }
                  },
                  title: LocaleKeys.continuee,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
