import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_icons.dart';
import '../../../core/shared_widgets/rounded_image.dart';
import '../../../generated/translations.g.dart';

class NavItemsList {
  static List<AppNavItem> navIcons(BuildContext context) => [
        AppNavItem(title: LocaleKeys.workout, icon: AppIcons.workoutIcon),
        AppNavItem(title: LocaleKeys.learn, icon: AppIcons.learnIcon),
        AppNavItem(icon: AppIcons.logoIcon),
        AppNavItem(title: LocaleKeys.progress, icon: AppIcons.progressIcon),
        AppNavItem(title: LocaleKeys.calculator, icon: AppIcons.calculatorIcon),
      ];
}

class AppNavItem {
  final String? title;
  final String icon;
  final ImageTypes iconType;

  AppNavItem(
      {this.title, required this.icon, this.iconType = ImageTypes.assets});
}
