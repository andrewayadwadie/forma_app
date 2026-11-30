import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/injection.dart';
import 'bloc/compare_progress_bloc.dart';
import 'widgets/add_picture_card_builder.dart';
import 'widgets/comare_progress_app_bar_builder.dart';

@RoutePage()
class CompareProgressScreen extends StatelessWidget {
  const CompareProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt.get<CompareProgressBloc>()..add(CompareProgressEvent.started()),
      child: Scaffold(
        appBar: ComareProgressAppBarBuilder(),
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(2, (index) {
              return AddPictureCardBuilder(index: index);
            }),
          ),
        ),
      ),
    );
  }
}
