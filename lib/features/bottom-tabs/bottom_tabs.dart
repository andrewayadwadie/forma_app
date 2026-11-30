import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/router/router.dart';

import '../../core/enums/request_state.dart';
import '../profile/presentation/profile/bloc/profile_bloc.dart';
import 'widgets/app_nav_bar.dart';

TabsRouter? tabsRouter;
void popToTabIndex(BuildContext context, int tabIndex) {
  context.router.popUntilRouteWithName(BottomTabsRoute.name);

  tabsRouter!.setActiveIndex(tabIndex);
}

@RoutePage()
class BottomTabsScreen extends StatefulWidget {
  const BottomTabsScreen({super.key});

  @override
  State<BottomTabsScreen> createState() => _BottomTabsScreenState();
}

class _BottomTabsScreenState extends State<BottomTabsScreen> {
  @override
  void initState() {
    // WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
    //   if (context.read<ProfileBloc>().state.isAuthorized == false) {
    //     showSessionExpiredDialog(context);
    //   }
    // });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state.requestState == RequestState.loaded && state.user == null) {
          context.router.replaceAll([LoginRoute()]);
        }
      },
      child: Scaffold(
        // resizeToAvoidBottomInset: false,
        body: AutoTabsRouter(
          homeIndex: 2,
          routes: [
            const WorkoutRoute(),
            const LearnRoute(),
            const FormaProgramsRoute(),
            const ProgressRoute(),
            const CalcultorRoute(),
            ProfileRoute(),
          ],
          transitionBuilder: (context, child, animation) => FadeTransition(
            opacity: animation,
            child: child,
          ),
          builder: (ctx, child) {
            tabsRouter = AutoTabsRouter.of(ctx);

            return Scaffold(
                resizeToAvoidBottomInset: false,
                body: child,
                bottomNavigationBar: AppNavBar(
                  activeIndex: tabsRouter?.activeIndex ?? 2,
                  onTap: (index) {
                    tabsRouter?.setActiveIndex(index);
                  },
                ));
          },
        ),
      ),
    );
  }
}
