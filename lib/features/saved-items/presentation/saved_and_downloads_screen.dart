import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/shared_widgets/app-bars/defualt_app_bar.dart';
import 'widgets/saved_and_downloads_taps_builder.dart';
import 'widgets/taps/downloads_items_tap.dart';
import '../../../generated/translations.g.dart';

import 'bloc/saved_and_dowloads_bloc.dart';
import 'widgets/taps/saved_items_tap.dart';

@RoutePage()
class SavedAndDownloadsScreen extends StatefulWidget {
  const SavedAndDownloadsScreen({super.key});

  @override
  State<SavedAndDownloadsScreen> createState() =>
      _SavedAndDownloadsScreenState();
}

class _SavedAndDownloadsScreenState extends State<SavedAndDownloadsScreen>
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
    return BlocProvider(
      lazy: false,
      create: (context) => getIt.get<SavedAndDowloadsBloc>()
        ..add(SavedAndDowloadsEvent.getSavedItems()),
      child: BlocBuilder<SavedAndDowloadsBloc, SavedAndDowloadsState>(
        builder: (context, state) {
          return DefaultTabController(
            length: 2,
            child: Scaffold(
              appBar: DefaultAppBar(
                title: LocaleKeys.my_items,
                bottomWidget: SavedAndDownloadsTapsBuilder(
                  controller: controller,
                  onChange: () {
                    if (controller?.index == 0) {
                      context
                          .read<SavedAndDowloadsBloc>()
                          .add(SavedAndDowloadsEvent.getSavedItems());
                    } else {
                      context
                          .read<SavedAndDowloadsBloc>()
                          .add(SavedAndDowloadsEvent.getDownloadItems());
                    }
                    setState(() {});
                  },
                ),
              ),
              body: TabBarView(
                controller: controller,
                children: [
                  SavedItemsTap(),
                  DownloadItemsTap(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
