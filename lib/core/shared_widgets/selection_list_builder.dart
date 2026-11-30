import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../features/calculator/presentation/screens/calcultor-steps/bloc/calcultor_steps_bloc.dart';
import '../../features/calculator/presentation/screens/calcultor-steps/enums/activity_levels_enum.dart';

import '../theme/app_colors.dart';
import 'text/app_text.dart';
import 'text/app_text_style_enum.dart';

abstract class SelectableItem {
  String get text;
}

class SelectionListBuilder<T extends SelectableItem> extends StatelessWidget {
  const SelectionListBuilder(
      {super.key,
      required this.activeIndex,
      required this.items,
      required this.onSelect});
  final List<T> items;
  final int activeIndex;
  final Function(T item) onSelect;
  @override
  Widget build(BuildContext context) {
    return BlocSelector<CalcultorStepsBloc, CalcultorStepsState,
        ActivityLevelsEnum?>(
      selector: (state) {
        return state.activityLevels;
      },
      builder: (context, state) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: items.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () => onSelect(items[index]),
              child: SelectionitemCard<T>(
                isActive: activeIndex == index,
                title: items[index].text,
              ),
            );
          },
        );
      },
    );
  }
}

class SelectionitemCard<T> extends StatelessWidget {
  const SelectionitemCard(
      {super.key, required this.title, this.isActive = false});
  final String title;
  final bool isActive;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        border: Border.all(
            color: isActive ? AppColors.primaryColor : AppColors.white),
        color: isActive ? Colors.transparent : AppColors.grey500,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          AppText(
            title: title,
            style: AppTextStyle.interGray200W400F14,
          ),
          Spacer(),
          Container(
            width: 18.w,
            height: 18.w,
            decoration: BoxDecoration(
                color: isActive ? AppColors.white : Colors.transparent,
                border: Border.all(
                  width: isActive ? 4 : 1,
                  color: isActive ? AppColors.primaryColor : AppColors.grey,
                ),
                shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }
}
