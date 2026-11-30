import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../data/models/program-model/program_model.dart';
import 'package:gap/gap.dart';
import 'package:gif/gif.dart';

import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../generated/translations.g.dart';
import '../../../shared/widgets/form_slider_item_card.dart';
import '../widgets/forma_quiz_app_bar.dart';

@RoutePage()
class RecommendedProgramScreen extends StatefulWidget {
  const RecommendedProgramScreen({super.key, required this.recommanedProgram});
  final ProgramModel recommanedProgram;

  @override
  State<RecommendedProgramScreen> createState() =>
      _RecommendedProgramScreenState();
}

class _RecommendedProgramScreenState extends State<RecommendedProgramScreen>
    with TickerProviderStateMixin {
  late GifController _gifController;

  @override
  void initState() {
    _gifController = GifController(vsync: this);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: FormaQuizAppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Gif(
              controller: _gifController,
              image: AssetImage(AppIcons.checkGifIcon),
              autostart: Autostart.loop,
              height: 100.h,
            ),
            AppText(
              title: LocaleKeys.recommended_program,
              style: AppTextStyle.poppinsBlackW800F24,
            ),
            Gap(50.h),
            FormSliderItemCard(
              width: double.infinity,
              height: 400.h,
              programModel: widget.recommanedProgram,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: AppButton.outline(
          title: LocaleKeys.try_again,
          appButtonConfig: AppButtonConfig(
            margin: EdgeInsets.symmetric(vertical: 15.h),
            padding: EdgeInsets.zero,
            backgroundColor: AppColors.white,
            textStyle: AppTextStyle.interBlackW700F16,
            width: double.infinity,
          ),
          onTap: () {
            context.router.replace(QuizSelectionRoute());
          },
        ),
      ),
    );
  }
}
