import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/enums/request_state.dart';
import '../../../../../core/router/router.dart';
import '../../../../../core/shared_widgets/loading_widget.dart';
import '../../../../../core/shared_widgets/rounded_image.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import 'empty_tap.dart';
import 'package:gap/gap.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../workout/data/models/day-model/day_model.dart';
import '../../bloc/saved_and_dowloads_bloc.dart';

class DownloadItemsTap extends StatelessWidget {
  const DownloadItemsTap({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SavedAndDowloadsBloc, SavedAndDowloadsState>(
      builder: (context, state) {
        if (state.requestState == RequestState.loading) {
          return LoadingWidget();
        } else if (state.dowloadItems.isEmpty) {
          return EmptyTap(isSaved: false);
        } else {
          return ListView.builder(
              itemCount: state.dowloadItems.length,
              itemBuilder: (context, index) {
                final DayModel item = state.dowloadItems[index];
                return DownloadItemCardBuilder(item: item);
              });
        }
      },
    );
  }
}

class DownloadItemCardBuilder extends StatelessWidget {
  const DownloadItemCardBuilder({super.key, required this.item});
  final DayModel item;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 20.w,
        vertical: 20.h,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0xFFF1F5F9),
            offset: Offset(0, 4),
            blurRadius: 4,
            spreadRadius: 0,
          ),
        ],
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          RoundedCachedImage(
              model: RoundedCachedImageModel(
            onTap: () {
              context.pushRoute(VideoPlayerRoute(
                  videoUrl: item.video ?? "", isFullScreen: true));
            },
            width: 160.w,
            height: 110.w,
            imageType: ImageTypes.files,
            borderRadius: BorderRadius.circular(8.r),
            file: File(
              item.image ?? "",
            ),
          )),
          Gap(10.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(
                    vertical: 4.h,
                    horizontal: 12.w,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.buttonDisabledColor,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: AppText(
                    title: item.name ?? "not_set",
                    style: AppTextStyle.interGray700w400f10,
                  )),
              Gap(10.h),
              AppText(
                title: item.overview ?? "",
                style: AppTextStyle.interGray700w400f10,
              )
            ],
          )
        ],
      ),
    );
  }
}
