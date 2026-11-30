import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/enums/request_state.dart';
import '../../../core/shared_widgets/loading_widget.dart';
import '../bloc/video_player_bloc.dart';
import 'custom_video_slider_bar.dart';
import 'video_contoller_bar.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerBodyBuilder extends StatelessWidget {
  const VideoPlayerBodyBuilder({super.key, this.height});
  final double? height;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VideoPlayerBloc, VideoPlayerState>(
      builder: (context, state) {
        if (state.requestState == RequestState.loading) {
          return Center(child: LoadingWidget());
        }

        final bloc = context.watch<VideoPlayerBloc>();

        return Stack(
          children: [
            Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(color: Colors.black)),
            if (bloc.controller != null)
              SizedBox(
                width: double.infinity,
                height: bodyHeight(context, state),
                child: VideoPlayer(bloc.controller!),
              ),
            Positioned(
              top: videoContollerBarPostitonFromTop(state),
              child: VideoContollerBar(),
            ),
            // Video Progress Slider
            Visibility(
              visible: state.isFullScreen,
              child: Positioned(
                bottom: 10.h,
                child: CustomVideoSliderBar(),
              ),
            ),
            Visibility(
              visible: !state.isFullScreen,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter, // 0deg equivalent
                    end: Alignment.bottomCenter, // 180deg equivalent
                    colors: [
                      Colors.black.withValues(alpha: 0.2), // rgba(0, 0, 0, 0.2)
                      Colors.black
                          .withValues(alpha: 0.06), // rgba(0, 0, 0, 0.06)
                      Colors.black, // #000000
                    ],
                    stops: [0.0, 0.4, 1.0], // Match the CSS percentages
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  double? bodyHeight(BuildContext context, VideoPlayerState state) {
    return height ??
        (state.isFullScreen
            ? MediaQuery.sizeOf(context).height
            : MediaQuery.sizeOf(context).height * 0.7);
  }

  double videoContollerBarPostitonFromTop(VideoPlayerState state) {
    if (height != null) {
      return height! / 2.5;
    } else {
      return !state.isFullScreen ? 250.h : 370.h;
    }
  }
}
