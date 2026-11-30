import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../profile/presentation/profile/bloc/profile_bloc.dart';
import 'package:gap/gap.dart';
import 'package:hero_animation/hero_animation.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/app_images.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../bottom-tabs/bottom_tabs.dart';

class FormaAppBar extends StatelessWidget implements PreferredSizeWidget {
  const FormaAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: AppBar(
      centerTitle: true,
      leadingWidth: 50.w,
      elevation: 0,
      shadowColor: Colors.white,
      scrolledUnderElevation: 0,
      leading: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Color(0xffFAE3F2).withValues(alpha: 0.4),
          shape: BoxShape.circle,
        ),
        margin: EdgeInsetsDirectional.only(start: 10.w),
        child: IconWidget(
          iconConfig: IconConfig(
            name: AppIcons.calendarIcon,
            onTap: () {},
          ),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () => tabsRouter?.setActiveIndex(5),
          child: CircleAvatar(
              backgroundColor: AppColors.grey,
              backgroundImage: profileImage(context)),
        ),
        Gap(10.w),
      ],
      title: SizedBox(
        width: 90.w,
        height: 20.h,
        child: HeroAnimationScene(
          duration: const Duration(minutes: 500),
          child: Hero(
            tag: "logo",
            child: Image.asset(
              AppImages.darkLogo,
            ),
          ),
        ),
      ),
    ));
  }

  ImageProvider? profileImage(BuildContext context) {
    if (context.read<ProfileBloc>().state.user?.profileImage == null) {
      return null;
    } else {
      return NetworkImage(
          context.read<ProfileBloc>().state.user!.profileImage!);
    }
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(60.h);
}
