import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import '../../../data/models/module_model.dart';
import 'package:video_player/video_player.dart';

@RoutePage()
class EducationVideosListPlayerScreen extends StatefulWidget {
  const EducationVideosListPlayerScreen({super.key, required this.module});
  final ModuleVideoModel module;

  @override
  State<EducationVideosListPlayerScreen> createState() =>
      _EducationVideosListPlayerScreenState();
}

class _EducationVideosListPlayerScreenState
    extends State<EducationVideosListPlayerScreen> {
  late VideoPlayerController _controller;
  bool isMinimized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(
        'https://www.learningcontainer.com/wp-content/uploads/2020/05/sample-mp4-file.mp4'))
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Fullscreen Video
          if (!isMinimized)
            Center(
              child: _controller.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: _controller.value.aspectRatio,
                      child: VideoPlayer(_controller),
                    )
                  : CircularProgressIndicator(),
            ),
          // Minimize Button
          Positioned(
            top: 40,
            right: 20,
            child: IconButton(
              icon: Icon(Icons.minimize, color: Colors.white),
              onPressed: () {
                setState(() {
                  isMinimized = true;
                });
              },
            ),
          ),
          // Floating Minimized Video
          if (isMinimized)
            Align(
              alignment: Alignment.bottomRight,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isMinimized = false;
                  });
                },
                child: Container(
                  width: 160,
                  height: 90,
                  color: Colors.black,
                  child: _controller.value.isInitialized
                      ? AspectRatio(
                          aspectRatio: _controller.value.aspectRatio,
                          child: VideoPlayer(_controller),
                        )
                      : CircularProgressIndicator(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
