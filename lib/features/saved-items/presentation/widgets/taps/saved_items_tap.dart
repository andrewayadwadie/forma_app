import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/enums/request_state.dart';
import '../../../../../core/shared_widgets/loading_widget.dart';
import 'empty_tap.dart';

import '../../bloc/saved_and_dowloads_bloc.dart';

class SavedItemsTap extends StatelessWidget {
  const SavedItemsTap({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SavedAndDowloadsBloc, SavedAndDowloadsState>(
      builder: (context, state) {
        if (state.requestState == RequestState.loading) {
          return LoadingWidget();
        } else if (state.savedItems.isEmpty) {
          return EmptyTap(isSaved: true);
        } else {
          return EmptyTap(isSaved: false);
        }
      },
    );
  }
}
