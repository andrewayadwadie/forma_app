import 'package:material_ui/material_ui.dart';

import '../theme/custom_theme_data.dart';

extension CustomTheme on ThemeData {
  ICustomThemeData get custom {
    return brightness == Brightness.dark
        ? CustomDarkTheme.shared
        : CustomLightTheme.shared;
  }
}
