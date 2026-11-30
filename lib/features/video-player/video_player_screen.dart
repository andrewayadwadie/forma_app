import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'widgets/video_player_body_builder.dart';

import 'bloc/video_player_bloc.dart';
import 'widgets/video_contoller_bar.dart';

@RoutePage()
class VideoPlayerScreen extends StatelessWidget {
  final String videoUrl;
  final bool isFullScreen;
  final VideoContollerBarBuilder? barBuilder;
  final double? height;
  const VideoPlayerScreen(
      {super.key,
      required this.videoUrl,
      required this.isFullScreen,
      this.barBuilder,
      this.height});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VideoPlayerBloc()
        ..add(VideoPlayerEvent.started(videoUrl, isFullScreen,
            barBuilder: barBuilder)),
      child: isFullScreen
          ? Scaffold(
              backgroundColor: Colors.white,
              body: VideoPlayerBodyBuilder(),
            )
          : VideoPlayerBodyBuilder(height: height),
    );
  }
}
