import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/theme/app_colors.dart';

import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../bloc/story_status/story_status_bloc.dart';

class CircularProgressIndicatorWithTimer extends StatelessWidget {
  const CircularProgressIndicatorWithTimer({
    super.key,
    required this.currentSet,
    required this.totalSets,
  });

  final int currentSet;
  final int totalSets;

  String _formatTime(int seconds) {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }

  @override
  Widget build(BuildContext context) {
    int percentage = ((currentSet / totalSets) * 100).floor();

    return BlocBuilder<StoryStatusBloc, StoryStatusState>(
      builder: (context, state) {
        return Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 65.w,
              height: 65.h,
              child: CircularProgressIndicator(
                value: currentSet / totalSets,
                strokeWidth: 1.0,
                backgroundColor: AppColors.grey300,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppText(
                  title: _formatTime(state.elapsedTime),
                  style: AppTextStyle.interWhiteW500F14,
                  isTranslated: false,
                ),
                AppText(
                  title: '$percentage%',
                  style: AppTextStyle.interWhiteW500F14,
                  isTranslated: false,
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
