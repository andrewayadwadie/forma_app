import '../../../../../../core/shared_widgets/selection_list_builder.dart';
import '../../../../../../generated/translations.g.dart';

enum GoalEnum implements SelectableItem {
  fattLoss(LocaleKeys.fat_loss, 0.85),
  maintain(LocaleKeys.maintain, 1),
  buildMuscle(LocaleKeys.build_muscle, 1.15);

  @override
  final String text;
  final double value;
  const GoalEnum(this.text, this.value);
}
