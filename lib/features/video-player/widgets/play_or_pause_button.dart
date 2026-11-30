import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/shared_widgets/app_button/app_button.dart';
import '../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../core/shared_widgets/text/app_text.dart';
import '../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../core/theme/app_colors.dart';
import '../bloc/video_player_bloc.dart';
import '../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class PlayOrPauseButton extends StatelessWidget {
  const PlayOrPauseButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VideoPlayerBloc, VideoPlayerState>(
      builder: (context, state) {
        return Column(
          children: [
            Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
              ),
              child: IconWidget(
                iconConfig: IconConfig(
                  onTap: () {
                    final bloc = context.read<VideoPlayerBloc>();

                    if (!state.isPlaying) {
                      bloc.add(VideoPlayerEvent.play());
                    } else {
                      bloc.add(VideoPlayerEvent.pause());
                    }
                  },
                  name:
                      !state.isPlaying ? AppIcons.playIcon : AppIcons.pauseIcon,
                  height: 40.w,
                  width: 40.w,
                  padding: EdgeInsets.all(5),
                ),
              ),
            ),
            Gap(10.h),
            AppText(
              title: !state.isPlaying ? LocaleKeys.play : LocaleKeys.pause,
              style: AppTextStyle.interGray400W600F12,
            )
          ],
        );
      },
    );
  }
}
