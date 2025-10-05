import '../../../../../../generated/translations.g.dart';

import '../../../../../../core/shared_widgets/selection_list_builder.dart';

enum ActivityLevelsEnum implements SelectableItem {
  sedentary(LocaleKeys.sedentary_des, 1.2),
  light(LocaleKeys.light_exercise, 1.375),
  moderate(LocaleKeys.moderate_exercise, 1.55),
  heavy(LocaleKeys.heavy_exercise, 1.725),
  athletic(LocaleKeys.athletic_exercise, 1.725);

  @override
  final String text;
  final double value;
  const ActivityLevelsEnum(this.text, this.value);
}
