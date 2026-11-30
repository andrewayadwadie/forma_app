import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'widgets/form_challenges_builder.dart';
import 'widgets/macros_list_builder.dart';
import 'widgets/no_subscription_builder.dart';
import 'widgets/subscribed_program_card.dart';

import '../../../forma/shared/widgets/forma_app_bar.dart';
import '../../../subscriptions/data/models/subscription-model/subscription_model.dart';
import '../../../subscriptions/presentation/bloc/subscriptions_bloc.dart';

@RoutePage()
class WorkoutTapScreen extends StatelessWidget {
  const WorkoutTapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: FormaAppBar(),
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          children: [
            Visibility(visible: false, child: NoSubscriptionBuilder()),
            BlocSelector<SubscriptionsBloc, SubscriptionsState,
                List<SubscriptionModel>>(
              selector: (state) {
                return state.subscriptions;
              },
              builder: (context, state) {
                if (state.isEmpty || state.first.package == null) {
                  return SizedBox();
                } else {
                  return SubscribedProgramCard(
                    programModel: state.first.package!,
                    progress: state.first.progress,
                  );
                }
              },
            ),
            Visibility(visible: true, child: FormChallengesBuilder()),
            Visibility(visible: true, child: MacrosListBuilder()),
          ],
        ));
  }
}
