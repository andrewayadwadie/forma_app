import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_icons.dart';
import 'mini_controller_button.dart';
import 'play_or_pause_button.dart';
import '../../../generated/translations.g.dart';

import '../../../core/router/router.dart';
import '../bloc/video_player_bloc.dart';

typedef VideoContollerBarBuilder = Widget Function(VideoPlayerState state);

class VideoContollerBar extends StatelessWidget {
  const VideoContollerBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VideoPlayerBloc, VideoPlayerState>(
      builder: (context, state) {
        if (state.barBuilder != null) {
          return state.barBuilder!(state);
        } else {
          return Container(
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            width: MediaQuery.sizeOf(context).width - 40.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                MiniControllerButton(
                  icon: AppIcons.volumeOffIcon,
                  title: LocaleKeys.mute,
                  onTap: () {
                    context
                        .read<VideoPlayerBloc>()
                        .add(VideoPlayerEvent.toggleMute());
                  },
                ),
                MiniControllerButton(
                  icon: AppIcons.backwardSecendsIcon,
                  title: "- 10 s",
                  onTap: () {
                    context
                        .read<VideoPlayerBloc>()
                        .add(VideoPlayerEvent.seek(Duration(seconds: -10)));
                  },
                ),
                PlayOrPauseButton(),
                MiniControllerButton(
                  icon: AppIcons.forwardSecondsIcon,
                  title: "+ 10 s",
                  onTap: () {
                    context
                        .read<VideoPlayerBloc>()
                        .add(VideoPlayerEvent.seek(Duration(seconds: 10)));
                  },
                ),
                Visibility(
                  visible: !state.isFullScreen,
                  child: MiniControllerButton(
                    icon: AppIcons.maximizeCircleIcon,
                    title: LocaleKeys.full_screen,
                    onTap: () {
                      context.router.push(
                        VideoPlayerRoute(
                            videoUrl: state.url!, isFullScreen: true),
                      );
                    },
                  ),
                ),
                Visibility(
                  visible: state.isFullScreen,
                  child: MiniControllerButton(
                    icon: AppIcons.minimizeIcon,
                    title: LocaleKeys.full_screen,
                    onTap: () {
                      context
                          .read<VideoPlayerBloc>()
                          .add(VideoPlayerEvent.toggleFullScreen());
                    },
                  ),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
