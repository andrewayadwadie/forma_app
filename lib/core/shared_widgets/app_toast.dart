import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';

class AppToast {
  static showErrorToast(BuildContext context, String errorMsg) {
    FocusScope.of(context).unfocus();
    showToast(
      tr(errorMsg),
      backgroundColor: Colors.red,
      context: context,
      duration: const Duration(seconds: 2),
      animation: StyledToastAnimation.scale,
    );
  }

  static showSuccessToast(BuildContext context, String msg) {
    FocusScope.of(context).unfocus();
    showToast(
      tr(msg),
      backgroundColor: Colors.green,
      duration: const Duration(seconds: 2),
      context: context,
      animation: StyledToastAnimation.scale,
    );
  }
}
