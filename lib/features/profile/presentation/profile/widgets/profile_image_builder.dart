import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/rounded_image.dart';
import '../../../../../core/shared_widgets/sheets/base_app_sheet.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../enums/profile_fields.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../../core/router/router.dart';
import '../../../../../core/utils/media_utils.dart';
import '../bloc/profile_bloc.dart';

class ProfileImageBuilder extends StatelessWidget {
  const ProfileImageBuilder({super.key, required this.update});
  final bool update;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 100.w,
                    width: 110.w,
                  ),
                  RoundedCachedImage(
                    model: RoundedCachedImageModel(
                      height: 90.w,
                      width: 90.w,
                      isCircle: true,
                      url: state.user?.profileImage,
                      file: state.updtedImage,
                      imageType: state.updtedImage == null
                          ? ImageTypes.network
                          : ImageTypes.files,
                    ),
                  ),
                  PositionedDirectional(
                    end: 5.w,
                    bottom: 5.w,
                    child: Container(
                      width: 30.w,
                      height: 30.h,
                      decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        shape: BoxShape.circle,
                      ),
                      child: IconWidget(
                        iconConfig: IconConfig(
                          onTap: () async {
                            if (update) {
                              _updateProfileImage(context);
                            } else {
                              context.router.push(UpdateProfileRoute());
                            }
                          },
                          padding: EdgeInsets.all(5.w),
                          name: AppIcons.cameraIcon,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Visibility(
                visible: !update,
                child: AppText(
                  title: state.user?.name ?? "",
                  style: AppTextStyle.poppinsBlackW600F20,
                ),
              )
            ],
          );
        },
      ),
    );
  }

  _updateProfileImage(BuildContext context) {
    showBaseAppSheet(
      AppSheetModel(
        context: context,
        height: MediaQuery.sizeOf(context).height * 0.25,
        title: "",
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              AppButton.icon(
                title: LocaleKeys.camera,
                iconConfig: IconConfig(name: AppIcons.cameraIcon),
                appButtonConfig: AppButtonConfig(
                  width: MediaQuery.sizeOf(context).width,
                  backgroundColor: AppColors.black,
                ),
                onTap: () async {
                  File? file = await MediaUtils.getImage(useCamera: true);
                  if (!context.mounted) return;
                  context.router.maybePop();
                  if (file != null) {
                    context.read<ProfileBloc>().add(
                        ProfileEvent.updateField(ProfileFields.image, file));
                  }
                },
              ),
              Gap(10.h),
              AppButton.icon(
                iconConfig: IconConfig(
                  name: AppIcons.widgetsIcon,
                  color: AppColors.white,
                ),
                appButtonConfig: AppButtonConfig(
                  width: MediaQuery.sizeOf(context).width,
                ),
                title: LocaleKeys.gallery,
                onTap: () async {
                  File? file = await MediaUtils.getImage();
                  if (!context.mounted) return;
                  context.router.maybePop();
                  if (file != null) {
                    context.read<ProfileBloc>().add(
                        ProfileEvent.updateField(ProfileFields.image, file));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
