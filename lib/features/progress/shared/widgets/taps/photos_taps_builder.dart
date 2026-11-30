import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_image_stack/flutter_image_stack.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_images.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import 'package:gap/gap.dart';

import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../generated/translations.g.dart';

class PhotosTapsBuilder extends StatelessWidget {
  const PhotosTapsBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 2,
      padding: EdgeInsets.all(20.w),
      itemBuilder: (context, index) {
        return PhotoCardBuilder(
          date: index == 0 ? "13 May 2024" : "14 Aug 2024",
          title: index == 0 ? "Beach Body Blitz." : "Dance Fit Fiesta",
          imagesCount: 20,
          onTap: () {},
          image: index == 0 ? AppTestImages.progress1 : AppTestImages.progress2,
        );
      },
    );
  }
}

class PhotoCardBuilder extends StatelessWidget {
  const PhotoCardBuilder(
      {super.key,
      required this.date,
      required this.onTap,
      required this.title,
      required this.imagesCount,
      required this.image});
  final String date;
  final VoidCallback onTap;
  final String title;
  final int imagesCount;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.h, horizontal: 5.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            title: date,
            style: AppTextStyle.poppinsBlackW400F14,
          )..modifyStyle(
              modifiedStyle:
                  TextStyle(color: AppColors.black.withValues(alpha: 0.4))),
          Gap(8.h),
          GestureDetector(
            onTap: () => onTap(),
            child: Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x1ABFBFBF),
                    offset: Offset(0, -9),
                    blurRadius: 20,
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x17BFBFBF),
                    offset: Offset(0, -36),
                    blurRadius: 36,
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x0DBFBFBF),
                    offset: Offset(0, -81),
                    blurRadius: 49,
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x03BFBFBF),
                    offset: Offset(0, -144),
                    blurRadius: 58,
                    spreadRadius: 0,
                  ),
                  BoxShadow(
                    color: Color(0x00BFBFBF),
                    offset: Offset(0, -225),
                    blurRadius: 63,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                          title: title, style: AppTextStyle.poppinsBlackW800F20)
                        ..modifyStyle(
                          modifiedStyle: TextStyle(
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      AppText(
                          title: "$imagesCount ${tr(LocaleKeys.picture)}",
                          style: AppTextStyle.poppinsPrimaryW700F14),
                      Gap(10.h),
                      FlutterImageStack(
                        imageList: _images,
                        showTotalCount: true,
                        totalCount: 15,
                        itemRadius: 30.r,
                        itemCount: 5,
                        itemBorderColor: AppColors.primaryColor,
                        itemBorderWidth: 1,
                        backgroundColor: AppColors.primaryColor,
                        extraCountTextStyle: TextStyle(
                          color: AppColors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 10.sp,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Image.asset(
                    image,
                    height: 100.h,
                    width: 85.w,
                    fit: BoxFit.fitHeight,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

List<String> _images = [
  'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a?ixid=MXwxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=2250&q=80',
  'https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80',
  'https://images.unsplash.com/photo-1612626256634-991e6e977fc1?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1712&q=80',
  'https://images.unsplash.com/photo-1593642702749-b7d2a804fbcf?ixid=MXwxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1400&q=80',
  'https://images.unsplash.com/photo-1593642532842-98d0fd5ebc1a?ixid=MXwxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=2250&q=80',
  'https://images.unsplash.com/photo-1612594305265-86300a9a5b5b?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1000&q=80',
  'https://images.unsplash.com/photo-1612626256634-991e6e977fc1?ixid=MXwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1712&q=80',
  'https://images.unsplash.com/photo-1593642702749-b7d2a804fbcf?ixid=MXwxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHw%3D&ixlib=rb-1.2.1&auto=format&fit=crop&w=1400&q=80'
];
