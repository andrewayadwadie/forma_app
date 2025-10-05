import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/helpers/extensions/date_time_ex.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/sheets/base_app_sheet.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../bloc/add_photo_progress_bloc.dart';
import '../../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../../core/shared_widgets/custom_date_picker.dart';

class AddProgressPhotosAppBarBuilder extends StatelessWidget
    implements PreferredSizeWidget {
  const AddProgressPhotosAppBarBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        child: Row(
          children: [
            Gap(5.w),
            GestureDetector(
              onTap: () {
                context.maybePop();
              },
              child: Container(
                child: Row(
                  children: [
                    RotatedBox(
                      quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
                      child: IconWidget(
                        iconConfig: IconConfig(
                            name: AppIcons.iosArrowBackIcon,
                            width: 15.w,
                            height: 15.w,
                            onTap: () => context.maybePop()),
                      ),
                    ),
                    Gap(3.w),
                    AppText(
                      title: LocaleKeys.back,
                      style: AppTextStyle.interBlueW400F15,
                    ),
                  ],
                ),
              ),
            ),
            Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                AppText(
                  title: LocaleKeys.upload_photos,
                  style: AppTextStyle.poppinsWhiteW500F17,
                )..modifyStyle(
                    modifiedStyle: TextStyle(fontSize: 18.sp, height: 2.2)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BlocSelector<AddPhotoProgressBloc, AddPhotoProgressState,
                        DateTime?>(
                      selector: (state) {
                        return state.date;
                      },
                      builder: (context, state) {
                        return AppText(
                          title: state?.formatDate() ?? "",
                          style: AppTextStyle.poppinsWhiteW400F10,
                        );
                      },
                    ),
                    Gap(10.w),
                    BlocSelector<AddPhotoProgressBloc, AddPhotoProgressState,
                        DateTime?>(
                      selector: (state) {
                        return state.date;
                      },
                      builder: (context, state) {
                        return RotatedBox(
                          quarterTurns: 3,
                          child: IconWidget(
                            iconConfig: IconConfig(
                                name: AppIcons.iosArrowBackIcon,
                                color: AppColors.primaryColor,
                                width: 9.w,
                                height: 15.w,
                                onTap: () {
                                  showBaseAppSheet(
                                    AppSheetModel(
                                      context: context,
                                      height:
                                          MediaQuery.sizeOf(context).height *
                                              0.7,
                                      title: LocaleKeys.select_date,
                                      child: CustomDatePicker(
                                        initialDate: state,
                                        onSelectDate: (date) {
                                          context
                                              .read<AddPhotoProgressBloc>()
                                              .add(AddPhotoProgressEvent
                                                  .selectDate(date));
                                        },
                                      ),
                                    ),
                                  );
                                }),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            Spacer(),
            Row(
              children: [
                IconWidget(
                  iconConfig: IconConfig(
                    name: AppIcons.infoIcon,
                    width: 24.w,
                    height: 24.w,
                    onTap: () => context.pushRoute(HowToTakePhotoRoute()),
                  ),
                ),
              ],
            ),
            Gap(5.w),
          ],
        ),
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(60.h);
}

class AppDatePicker extends StatelessWidget {
  const AppDatePicker({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.5,
      child: DatePickerDialog(
        helpText: '',
        firstDate: DateTime(2000),
        lastDate: DateTime.now(),
      ),
    );
  }
}
/*
DefaultAppBar(
        title: LocaleKeys.upload_photos,
        bkColor: AppColors.black,
        titleBuilder: 
        leadingWidth: 55.w,
        onBackBuilder: Container(
          color: Colors.red,
          child: Row(
            children: [
              RotatedBox(
                quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
                child: IconWidget(
                  iconConfig: IconConfig(
                      name: AppIcons.iosArrowBackIcon,
                      width: 15.w,
                      height: 15.w),
                ),
              ),
              Gap(3.w),
              AppText(
                title: LocaleKeys.back,
                style: AppTextStyle.interBlueW400F15,
              ),
            ],
          ),
        ),
        // AppButton.icon(
        //   iconConfig: IconConfig(
        //     name: AppIcons.iosArrowBackIcon,
        //     quarterTurns: context.locale.languageCode == "ar" ? 2 : 0,
        //   ),
        //   appButtonConfig: AppButtonConfig(
        //     padding: EdgeInsets.zero,
        //     backgroundColor: AppColors.black,
        //     elevation: 0,
        //     width: 40.w,
        //     textStyle: AppTextStyle.interBlueW400F15,
        //     margin: EdgeInsets.zero,
        //   ),
        //   title: tr(LocaleKeys.back),
        //   onTap: () {},
        // ),
      ),*/
