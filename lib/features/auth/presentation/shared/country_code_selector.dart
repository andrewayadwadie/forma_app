import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../core/shared_widgets/sheets/base_app_sheet.dart';
import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:gap/gap.dart';

import '../../../../core/enums/phone_providers_enum.dart';

class PhoneServiceProviderSelector extends StatefulWidget {
  const PhoneServiceProviderSelector(
      {super.key, required this.onSelect, this.selectedCountryCode});
  final String? selectedCountryCode;
  final Function(String countryCode) onSelect;

  @override
  State<PhoneServiceProviderSelector> createState() =>
      _PhoneServiceProviderSelectorState();
}

class _PhoneServiceProviderSelectorState
    extends State<PhoneServiceProviderSelector> {
  PhoneProvidersEnum _selectedItem = PhoneProvidersEnum.values.first;
  @override
  void initState() {
    if (widget.selectedCountryCode != null) {
      _selectedItem = PhoneProvidersEnum.values
          .firstWhere((element) => element.key == widget.selectedCountryCode);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _onSelect(context),
      child: Container(
        padding: EdgeInsets.only(
          top: 16.w,
          right: 6.w,
          bottom: 16.w,
          left: 10.w,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.grey, width: 1.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconWidget(
              iconConfig: IconConfig(
                name: _selectedItem.icon,
              ),
            ),
            Gap(5.w),
            AppText(
                title: "+2${_selectedItem.key}",
                style: AppTextStyle.interBlackW400F14),
            Gap(5.w),
            SvgPicture.asset(AppIcons.expandMoreIcon),
          ],
        ),
      ),
    );
  }

  void _onSelect(BuildContext context) {
    return showBaseAppSheet(
      AppSheetModel(
        context: context,
        height: MediaQuery.of(context).size.height * 0.4,
        title: "",
        onCancel: () {},
        child: ListView.builder(
          itemCount: PhoneProvidersEnum.values.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return ListTile(
              onTap: () {
                widget.onSelect(PhoneProvidersEnum.values[index].key);
                setState(() {
                  _selectedItem = PhoneProvidersEnum.values[index];
                });
                context.router.maybePop();
              },
              leading: Image.asset(PhoneProvidersEnum.values[index].icon),
              trailing: AppText(
                  title: PhoneProvidersEnum.values[index].key,
                  style: AppTextStyle.interBlackW400F14),
              title: AppText(
                  title: PhoneProvidersEnum.values[index].name.toUpperCase(),
                  style: AppTextStyle.interBlackW400F17),
            );
          },
        ),
      ),
    );
  }
}
