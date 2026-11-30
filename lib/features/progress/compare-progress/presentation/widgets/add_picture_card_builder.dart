import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/rounded_image.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/utils/media_utils.dart';
import '../../../../../generated/translations.g.dart';

import '../bloc/compare_progress_bloc.dart';

class AddPictureCardBuilder extends StatelessWidget {
  const AddPictureCardBuilder({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context) {
    return BlocSelector<CompareProgressBloc, CompareProgressState, File?>(
      selector: (state) {
        return index == 0 ? state.beforeImage : state.afterImage;
      },
      builder: (context, state) {
        if (state != null) {
          return SelectedImageWidget(index: index, imageFile: state);
        }
        return GestureDetector(
          onTap: () async {
            File? file = await MediaUtils.getImage();
            if (file != null && context.mounted) {
              context
                  .read<CompareProgressBloc>()
                  .add(CompareProgressEvent.selectImage(index, file));
            }
          },
          child: DottedBorder(
            color: Color(0xff8B0E60),
            strokeWidth: 2,
            borderType: BorderType.RRect,
            radius: Radius.circular(16.r),
            dashPattern: [6, 6], // Adjust dash and gap length
            child: Container(
              width: 160.w,
              height: 400.h,
              color: Color(0xffFE12AC).withValues(alpha: 0.1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconWidget(
                    iconConfig: IconConfig(
                      name: AppIcons.circlePlusIcon,
                    ),
                  ),
                  SizedBox(height: 16),
                  AppText(
                    title: LocaleKeys.add,
                    style: AppTextStyle.poppinsDarkPurpleW800F16,
                  )..modifyStyle(
                      modifiedStyle: TextStyle(fontStyle: FontStyle.italic)),
                  AppText(
                    title: index == 0 ? LocaleKeys.before : LocaleKeys.after,
                    style: AppTextStyle.poppinsDarkPurpleW800F16,
                  )..modifyStyle(
                      modifiedStyle: TextStyle(
                          fontSize: 32.sp, fontStyle: FontStyle.italic)),
                  AppText(
                    title: LocaleKeys.picture,
                    style: AppTextStyle.poppinsDarkPurpleW800F16,
                  )..modifyStyle(
                      modifiedStyle: TextStyle(fontStyle: FontStyle.italic)),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class SelectedImageWidget extends StatelessWidget {
  const SelectedImageWidget(
      {super.key, required this.imageFile, required this.index});
  final File imageFile;
  final int index;
  @override
  Widget build(BuildContext context) {
    return RoundedCachedImage(
      model: RoundedCachedImageModel(
        width: 160.w,
        height: 500.h,
        borderRadius: BorderRadiusDirectional.only(
            // topStart: Radius.circular(160.r),
            // bottomStart: Radius.circular(160.r),
            ),
        file: imageFile,
        imageType: ImageTypes.files,
      ),
    );
    // SizedBox(
    //   width: 160.w,
    //   height: 500.h,
    //   child: Image.file(
    //     imageFile,
    //     fit: BoxFit.fill,
    //   ),
    // );
  }
}
