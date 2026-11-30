import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../bloc/video_player_bloc.dart';

class CustomVideoSliderBar extends StatelessWidget {
  const CustomVideoSliderBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VideoPlayerBloc, VideoPlayerState>(
      builder: (context, state) {
        final bloc = context.read<VideoPlayerBloc>();

        final position = state.position ?? Duration.zero;
        final duration = bloc.controller?.value.duration ?? Duration.zero;

        return Column(
          children: [
            // Full-width Slider
            SizedBox(
              width: MediaQuery.of(context).size.width, // Full screen width
              child: SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: AppColors.primaryColor,
                  inactiveTrackColor: Colors.grey[300], // Track color
                  thumbColor: AppColors.primaryColor,

                  overlayColor: const Color(0x29650744), // Thumb overlay
                  thumbShape:
                      const RoundSliderThumbShape(enabledThumbRadius: 8.0),
                  overlayShape:
                      const RoundSliderOverlayShape(overlayRadius: 16.0),
                ),
                child: Slider(
                  min: 0,
                  max: duration.inSeconds.toDouble(),
                  value: position.inSeconds
                      .toDouble()
                      .clamp(0, duration.inSeconds.toDouble()),
                  onChanged: (value) {
                    // Update position while dragging
                    bloc.add(VideoPlayerEvent.seek(
                        Duration(seconds: value.toInt())));
                  },
                ),
              ),
            ),
            // Time Indicators
            Container(
              width: MediaQuery.sizeOf(context).width,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _formatDuration(position),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  Text(
                    _formatDuration(duration),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  // Helper method to format Duration into mm:ss
  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);
    return '${minutes.toString().padLeft(1, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
