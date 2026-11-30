import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_text_form_field.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'bloc/add_photo_progress_bloc.dart';
import 'widgets/add_progress_photos_app_bar_builder.dart';
import 'widgets/custom_tab_selector.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import 'widgets/custom_camera_widget.dart';

@RoutePage()
class AddPhotoProgressScreen extends StatefulWidget {
  const AddPhotoProgressScreen({super.key});

  @override
  State<AddPhotoProgressScreen> createState() => _AddPhotoProgressScreenState();
}

class _AddPhotoProgressScreenState extends State<AddPhotoProgressScreen> {
  FocusNode focusNode = FocusNode();
  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<AddPhotoProgressBloc>()
        ..add(AddPhotoProgressEvent.started()),
      child: BlocBuilder<AddPhotoProgressBloc, AddPhotoProgressState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: AppColors.black,
            appBar: AddProgressPhotosAppBarBuilder(),
            body: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              children: [
                CustomTabSelector(),
                CustomCameraWidget(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      title: LocaleKeys.weight,
                      style: AppTextStyle.poppinsWhiteW500F14,
                    ),
                    AppTextFormField(
                      hintText: LocaleKeys.enter_your_wight,
                      labelText: LocaleKeys.enter_your_wight,
                      labelStyle: AppTextStyle.poppinsWhite60W400F10,
                      hintStyle: GoogleFonts.poppins(
                        color: AppColors.white.withValues(alpha: 0.6),
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      inputStyle: GoogleFonts.poppins(
                        color: AppColors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      keyboard: TextInputType.numberWithOptions(decimal: true),
                      suffixText: LocaleKeys.kg,
                      suffixStyle: GoogleFonts.poppins(
                        color: AppColors.white,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                      ),
                      width: 160.w,
                      borderColor: AppColors.black,
                      onChanged: (value) {
                        context
                            .read<AddPhotoProgressBloc>()
                            .add(AddPhotoProgressEvent.addWeight(value));
                      },
                    ),
                  ],
                ),
                Gap(20.h),
                AppButton.basic(
                  onTap: () {},
                  title: LocaleKeys.save_to_progress,
                  appButtonConfig: AppButtonConfig(
                    borderRadius: 8.r,
                    textStyle: AppTextStyle.interWhiteW800F16,
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
