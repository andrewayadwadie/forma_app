import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/router/router.dart';
import 'widgets/profile_item_builder.dart';
import 'widgets/referbanner_builder.dart';
import 'widgets/social_item_builder_bar.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import 'bloc/profile_bloc.dart';
import 'widgets/profile_image_builder.dart';

@RoutePage()
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size.fromHeight(150.h),
          child: ProfileImageBuilder(update: false)),
      body: ListView(
        children: [
          ProfileItemBuilder(
            title: LocaleKeys.notifications,
            icon: AppIcons.notificationIcon,
            onTap: () {},
          ),
          ProfileItemBuilder(
            title: LocaleKeys.saved_downloads,
            icon: AppIcons.saveIcon,
            onTap: () {
              context.pushRoute(SavedAndDownloadsRoute());
            },
          ),
          ProfileItemBuilder(
            title: LocaleKeys.manage_payments,
            icon: AppIcons.paymentIcon,
            onTap: () {},
          ),
          ProfileItemBuilder(
            title: LocaleKeys.widget_installment,
            icon: AppIcons.widgetsIcon,
            onTap: () {},
          ),
          ProfileItemBuilder(
            title: LocaleKeys.join_our_facebook_group,
            icon: AppIcons.blueFacebookIcon,
            showBotttomBroder: false,
            onTap: () {},
          ),
          ReferbannerBuilder(),
          ProfileItemBuilder(
            title: LocaleKeys.contact_us,
            icon: AppIcons.contactIcon,
            onTap: () {},
          ),
          ProfileItemBuilder(
            title: LocaleKeys.help_support,
            icon: AppIcons.helpIcon,
            onTap: () {},
          ),
          ProfileItemBuilder(
            title: LocaleKeys.delete_account,
            icon: AppIcons.deleteIcon,
            onTap: () {},
          ),
          ProfileItemBuilder(
            title: LocaleKeys.logout,
            icon: AppIcons.logoutIcon,
            onTap: () {
              context.read<ProfileBloc>().add(ProfileEvent.logout());
              context.router.replaceAll([LoginRoute()]);
            },
          ),
          Gap(15.h),
          SocialItemBuilderBar(),
        ],
      ),
    );
  }
}
