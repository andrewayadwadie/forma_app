import 'package:material_ui/material_ui.dart';
import '../../../../../core/constants/app_images.dart';
import 'dart:async';

import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';

import '../../../../../core/shared_widgets/text/app_text.dart';

class RestWidget extends StatefulWidget {
  const RestWidget({
    super.key,
    required this.duration,
    required this.onRestEnd,
  });
  final Duration duration;
  final VoidCallback onRestEnd;

  @override
  State<RestWidget> createState() => _RestWidgetState();
}

class _RestWidgetState extends State<RestWidget> {
  late int _remainingTime;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    _startTimer(widget.duration);
  }

  void _startTimer(Duration duration) {
    _remainingTime = duration.inSeconds;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime > 0) {
        setState(() {
          _remainingTime--;
        });
      } else {
        timer.cancel();
        widget.onRestEnd();
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.black,
        image: const DecorationImage(
          image: AssetImage(AppImages.setRest),
          fit: BoxFit.contain,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(
            title: 'Rest',
            style: AppTextStyle.interWhiteW400F17,
          ),
          AppText(
            title: '$_remainingTime',
            style: AppTextStyle.interWhiteW700F60,
          ),
          AppText(
            title: 'sec',
            style: AppTextStyle.interWhiteW400F17,
          ),
        ],
      ),
    );
  }
}
