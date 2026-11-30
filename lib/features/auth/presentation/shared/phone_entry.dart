import 'dart:developer';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/enums/phone_providers_enum.dart';
import '../../../../core/shared_widgets/app_text_form_field.dart';
import 'country_code_selector.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

class PhoneEntry extends StatefulWidget {
  const PhoneEntry({
    super.key,
    this.margin,
    this.node,
    this.onFieldSubmitted,
    this.onChanged,
    this.initValue,
  });
  final String? initValue;
  final EdgeInsets? margin;
  final FocusNode? node;
  final Function(String? value)? onFieldSubmitted;
  final Function(String? value)? onChanged;

  @override
  State<PhoneEntry> createState() => _PhoneEntryState();
}

class _PhoneEntryState extends State<PhoneEntry> {
  final TextEditingController _controller = TextEditingController();

  String? selectedCountryCode;
  @override
  void initState() {
    if (widget.initValue != null) {
      _controller.text = widget.initValue!.substring(5);
      selectedCountryCode = widget.initValue!.substring(2, 5);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.margin ?? EdgeInsets.symmetric(horizontal: 20.w),
      child: Row(
        children: [
          PhoneServiceProviderSelector(
            selectedCountryCode: selectedCountryCode,
            onSelect: (countryCode) {
              log("countryCode $countryCode");
              setState(() {
                selectedCountryCode = countryCode;
              });
            },
          ),
          Gap(10.w),
          Expanded(
            child: AppTextFormField(
              controller: _controller,
              labelText: LocaleKeys.enter_phone,
              hintText: "ex : 12345678",
              keyboard: TextInputType.phone,
              maxLength: 8,
              node: widget.node,
              onFieldSubmitted: widget.onFieldSubmitted,
              onChanged: (value) async {
                if (widget.onChanged != null) {
                  widget.onChanged!(
                    "${selectedCountryCode ?? PhoneProvidersEnum.values.first.key}$value",
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
