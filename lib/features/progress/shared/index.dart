import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import '../../../core/shared_widgets/app-bars/defualt_app_bar.dart';
import 'widgets/progress_buttons_builder.dart';
import '../../../generated/translations.g.dart';

import 'widgets/progress_taps_builder.dart';
import 'widgets/taps/photos_taps_builder.dart';

@RoutePage()
class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen>
    with SingleTickerProviderStateMixin {
  TabController? controller;
  @override
  void initState() {
    controller = TabController(length: 2, vsync: this);

    super.initState();
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: DefaultAppBar(
          title: LocaleKeys.progress,
          bottomWidget: ProgressTapsBuilder(
            controller: controller,
            onChange: () {
              setState(() {});
            },
          ),
        ),
        body: TabBarView(
          controller: controller,
          children: [
            PhotosTapsBuilder(),
            PhotosTapsBuilder(),
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: ProgressButtonsBuilder(),
      ),
    );
  }
}
