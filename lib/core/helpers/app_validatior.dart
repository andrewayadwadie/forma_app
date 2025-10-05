import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';

import '../../generated/translations.g.dart';

mixin AppValidatior {
  static String? isNullOrEmpty(String? value, {String? message}) {
    return value == null || value.isEmpty
        ? tr(message ?? LocaleKeys.field_required)
        : null;
  }

  static Future<String?> isVaildPhoneNumber(String? phoneNumber,
      {String countryCode = '+20'}) async {
    if (isNullOrEmpty(phoneNumber) != null) {
      return isNullOrEmpty(phoneNumber, message: LocaleKeys.enter_phone);
    }

    bool? isValid;
    if (countryCode == '+966' && !RegExp(r'^5\d{8}$').hasMatch(phoneNumber!)) {
      isValid = false;
    } else if (countryCode == '+20' &&
        !RegExp(r'^(002|2|\+2)?01[0125][0-9]{8}$').hasMatch(phoneNumber!)) {
      log("phoneNumber $phoneNumber");
      isValid = false;
    }

    if (isValid == false) {
      return tr(LocaleKeys.invalid_phone);
    }
    return null;
  }

  static String? isVaildEmail(String? email) {
    if (isNullOrEmpty(email) != null) {
      return isNullOrEmpty(email, message: LocaleKeys.enter_email);
    }
    final emailPattern = RegExp(
        r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
    if (!emailPattern.hasMatch(email!)) {
      return tr(LocaleKeys.invalid_email);
    }
    return null;
  }
}
