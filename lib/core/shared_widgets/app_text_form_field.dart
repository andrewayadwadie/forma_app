// ignore_for_file: must_be_immutable

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:forma/core/shared_widgets/text/app_text.dart';
import 'package:forma/core/shared_widgets/text/app_text_style_enum.dart';
import 'package:forma/core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextFormField extends StatelessWidget {
  AppTextFormField(
      {super.key,
      this.labelText,
      required this.hintText,
      this.controller,
      this.validator,
      this.inputFormatters,
      this.keyboard,
      this.suffixIcon,
      this.suffix,
      this.obscure = false,
      this.onSave,
      this.error,
      this.onChanged,
      this.initValue,
      this.enabled = true,
      this.filledColor,
      this.readOnly = false,
      this.prefixIcon,
      this.maxLines = 3,
      this.inputStyle,
      this.onFieldSubmitted,
      this.width,
      this.onTap,
      this.node,
      this.suffixText,
      this.isTextEmpty = true,
      this.suffixStyle,
      this.maxLength,
      this.onEditingComplete,
      this.autofocus = false,
      this.contentPadding,
      this.showCounter = false,
      this.borderColor,
      this.height,
      this.radius = 8,
      this.labelStyle,
      this.hintStyle});
  final String? labelText;
  final String? hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboard;
  final Widget? suffixIcon;
  final String? error;
  final bool obscure;
  final Function? onSave;
  final Function(String)? onChanged;
  final String? initValue;
  final bool enabled;
  Color? filledColor;
  final Widget? prefixIcon;
  final bool readOnly;
  final int maxLines;
  final Widget? suffix;
  final TextStyle? inputStyle;
  final Function(String?)? onFieldSubmitted;
  final VoidCallback? onEditingComplete;
  final VoidCallback? onTap;
  final double? width;
  final FocusNode? node;
  final String? suffixText;
  final bool isTextEmpty;
  final TextStyle? suffixStyle;
  final int? maxLength;
  final bool autofocus;
  final EdgeInsets? contentPadding;
  final Color? borderColor;
  final bool showCounter;
  final double radius;
  final double? height;
  final TextStyle? hintStyle;
  final AppTextStyle? labelStyle;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        borderRadius: getRadius,
        border: _buildBorder(),
        color: filledColor ?? Colors.transparent,
      ),
      alignment: Alignment.center,
      child: TextFormField(
        autofocus: autofocus,
        onChanged: onChanged == null ? null : (value) => onChanged!(value),
        enabled: enabled,
        maxLines: keyboard == TextInputType.multiline ? maxLines : 1,
        onFieldSubmitted: onFieldSubmitted == null
            ? null
            : (value) => onFieldSubmitted!(value),
        initialValue: initValue,
        onEditingComplete: onEditingComplete,
        focusNode: node,
        onTap: onTap,
        textInputAction: TextInputAction.done,
        readOnly: onTap != null ? true : readOnly,
        style: inputStyle ??
            GoogleFonts.inter(
              height: 1.5, // Adjust text line height
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
        maxLength: maxLength,
        cursorColor: AppColors.primaryColor,
        decoration: InputDecoration(
          label: AppText(
              title: labelText ?? "",
              style: labelStyle ?? AppTextStyle.interBlackW400F14),
          counterText: showCounter ? null : '',
          contentPadding: contentPadding ??
              EdgeInsets.symmetric(
                vertical: (height ?? 45.h) / 2 - 14.sp, // Center the content
                horizontal: 20,
              ),
          hintStyle: hintStyle ??
              GoogleFonts.inter(
                color: AppColors.darkGrey,
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
              ),
          errorStyle: GoogleFonts.inter(
            color: AppColors.red,
            fontWeight: FontWeight.w400,
            fontSize: 12.sp,
          ),
          hintText: hintText == null ? null : tr(hintText!),
          filled: filledColor != null,
          fillColor: filledColor ?? Colors.white,
          errorMaxLines: 1,
          border: InputBorder.none,
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          suffix: suffix,
          errorText: error,
          suffixText: suffixText,
          suffixStyle: suffixStyle,
        ),
        keyboardType: keyboard,
        inputFormatters: inputFormatters,
        controller: controller,
        obscureText: obscure,
        obscuringCharacter: '*',
        validator: validator,
        onSaved: (value) {
          if (onSave != null) {
            onSave!(value);
          }
        },
      ),
    );
  }

  BorderRadius get getRadius => BorderRadius.circular(radius);

  Border? _buildBorder() {
    return Border.all(
      color: borderColor ?? AppColors.mediumGrey,
      width: 1,
    );
  }
}
