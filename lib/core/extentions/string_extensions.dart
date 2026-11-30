import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../generated/translations.g.dart';

extension StringValidator on String? {
  String? isNullOrEmpty(BuildContext context, {String? message}) {
    if (this == null || this!.trim().isEmpty) {
      return message ?? tr(LocaleKeys.field_required);
    }
    return null;
  }

  String? isValidNumber(BuildContext context, {String? message}) {
    if (this == null || this!.isEmpty) {
      return tr(LocaleKeys.field_required);
    } else if (int.tryParse(this!) == null) {
      return message ?? tr(LocaleKeys.invalid_number);
    } else {
      return null;
    }
  }

  String? isValidEmail(BuildContext context, {String? message}) {
    if (this == null || this!.isEmpty) {
      return tr(LocaleKeys.field_required);
    } else if (!RegExp(
            r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(this!)) {
      return message ?? tr(LocaleKeys.invalid_email);
    }
    return null;
  }

  DateTime? convertDateTimsString() {
    if (this == null || this!.trim().isEmpty) {
      return null;
    } else {
      return DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS").parse(this!);
    }
  }

  String obfuscatePhoneNumber() {
    // Check if the phone number has enough digits
    if (this == null || this!.length < 4) {
      throw ArgumentError("Phone number must have at least 4 digits.");
    }

    // Remove the first digit
    String withoutFirst = this!.substring(1);

    // Replace all digits except the last three with 'X'
    String obfuscated = withoutFirst
            .substring(0, withoutFirst.length - 3)
            .replaceAll(RegExp(r'\d'), 'X') +
        withoutFirst.substring(withoutFirst.length - 3);

    return obfuscated;
  }
}
