import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

abstract class AppThemes {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    canvasColor: Colors.white,
    primaryColor: AppColors.primaryColor,
    fontFamily: 'Avenir',
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      shadowColor: tabBarShadow,
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: Colors.pink[800],
      labelStyle: TextStyle(color: Colors.pink[800]),
      indicator: const UnderlineTabIndicator(
        borderSide: BorderSide(color: AppColors.primaryColor),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      shape: CircleBorder(),
      backgroundColor: AppColors.secondaryColor,
    ),
    dialogTheme: const DialogThemeData(backgroundColor: Colors.white),
    colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.cyan[600]),
  );
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color.fromARGB(255, 28, 28, 28),
    focusColor: AppColors.primaryColor,
    primaryColor: AppColors.primaryColor,
  );

  static const tabBarShadow = Color.fromARGB(12, 0, 0, 0);
}
