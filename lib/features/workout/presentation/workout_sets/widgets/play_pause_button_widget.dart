import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/story_status/story_status_bloc.dart';

class PlayPauseButton extends StatelessWidget {
  const PlayPauseButton({
    super.key,
    required this.onTap,
  });
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StoryStatusBloc, StoryStatusState>(
        builder: (context, state) {
      return GestureDetector(
          onTap: () {
            onTap();
            context
                .read<StoryStatusBloc>()
                .add(StoryStatusEvent.changeStoryStatus(!state.isPaused));
          },
          child: Container(
            width: 22.w,
            height: 22.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
            child: Icon(
              !state.isPaused ? Icons.play_arrow : Icons.pause,
              size: 14.sp,
              color: Colors.white,
            ),
          ));
    });
  }
}
