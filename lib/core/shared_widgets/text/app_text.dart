import 'package:easy_localization/easy_localization.dart' as easy;
import 'package:flutter/material.dart';
import '../../extentions/app_themes_extensions.dart';

import 'app_text_style_enum.dart';

// ignore: must_be_immutable
class AppText extends StatelessWidget {
  final AppTextStyle style;
  final String title;
  final bool isTranslated;
  @override
  Key? key;
  StrutStyle? strutStyle;
  TextAlign? textAlign;
  TextDirection? textDirection;
  Locale? locale;
  bool? softWrap;
  TextOverflow? overflow;
  double? textScaleFactor;
  int? maxLines;
  String? semanticsLabel;
  TextWidthBasis? textWidthBasis;
  TextHeightBehavior? textHeightBehavior;

  TextStyle? _modifiedStyle;
  AppText({
    super.key,
    required this.title,
    required this.style,
    this.isTranslated = true,
  });

  AppText.full({
    required this.title,
    required this.style,
    this.isTranslated = true,
    this.key,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.textScaleFactor,
    this.maxLines,
    this.semanticsLabel,
    this.textWidthBasis,
    this.textHeightBehavior,
  }) : super(key: null);

  modifyStyle({required TextStyle modifiedStyle}) {
    _modifiedStyle = modifiedStyle;
  }

  static TextStyle getStyle(
      {required BuildContext context, required AppTextStyle style}) {
    switch (style) {
      case AppTextStyle.blackW500F24:
        return Theme.of(context).custom.blackW500F24;
      case AppTextStyle.whiteW800F16:
        return Theme.of(context).custom.whiteW800F16;
      case AppTextStyle.interPrimaryW400F17:
        return Theme.of(context).custom.interPrimaryW400F17;
      case AppTextStyle.poppinsBlackW500F17:
        return Theme.of(context).custom.poppinsBlackW500F17;
      case AppTextStyle.interBlueW400F13:
        return Theme.of(context).custom.interBlueW400F13;
      case AppTextStyle.poppinsBlackW400F22:
        return Theme.of(context).custom.poppinsBlackW400F22;
      case AppTextStyle.poppinsBlackW400F14:
        return Theme.of(context).custom.poppinsBlackW400F14;
      case AppTextStyle.poppinsBlackW500F22:
        return Theme.of(context).custom.poppinsBlackW500F22;
      case AppTextStyle.poppinsBlackW500F16:
        return Theme.of(context).custom.poppinsBlackW500F16;
      case AppTextStyle.poppinsBlackW900F28:
        return Theme.of(context).custom.poppinsBlackW900F28;
      case AppTextStyle.interBlackW400F14:
        return Theme.of(context).custom.interBlackW400F14;
      case AppTextStyle.interBlackW600F20:
        return Theme.of(context).custom.interBlackW600F20;
      case AppTextStyle.interBlackW400F17:
        return Theme.of(context).custom.interBlackW400F17;
      case AppTextStyle.interBlueW400F15:
        return Theme.of(context).custom.interBlueW400F15;
      case AppTextStyle.poppinsWhiteW500F17:
        return Theme.of(context).custom.poppinsWhiteW500F17;
      case AppTextStyle.poppinsBlackW600F20:
        return Theme.of(context).custom.poppinsBlackW600F20;
      case AppTextStyle.interPrimaryW800F16:
        return Theme.of(context).custom.interPrimaryW800F16;
      case AppTextStyle.poppinsDimGrayW500F10:
        return Theme.of(context).custom.poppinsDimGrayW500F10;
      case AppTextStyle.poppinsDimGrayW400F8:
        return Theme.of(context).custom.poppinsDimGrayW400F8;
      case AppTextStyle.interBlackW800F24:
        return Theme.of(context).custom.interBlackW800F24;
      case AppTextStyle.interMediumGrayW700F16:
        return Theme.of(context).custom.interMediumGrayW700F16;
      case AppTextStyle.interPrimaryW700F16:
        return Theme.of(context).custom.interPrimaryW700F16;
      case AppTextStyle.interRedW400F14:
        return Theme.of(context).custom.interRedW400F14;
      case AppTextStyle.interBlackW700F16:
        return Theme.of(context).custom.interBlackW700F16;
      case AppTextStyle.poppinsPrimaryW800F10:
        return Theme.of(context).custom.poppinsPrimaryW800F10;
      case AppTextStyle.poppinsPrimaryW400F8:
        return Theme.of(context).custom.poppinsPrimaryW400F8;
      case AppTextStyle.interBlackW700F24:
        return Theme.of(context).custom.interBlackW700F24;
      case AppTextStyle.interBlackW800F14:
        return Theme.of(context).custom.interBlackW800F14;
      case AppTextStyle.interNavGaryColorW600F10:
        return Theme.of(context).custom.interNavGaryColorW600F10;
      case AppTextStyle.interPrimaryW800F10:
        return Theme.of(context).custom.interPrimaryW800F10;
      case AppTextStyle.poppinsWhiteW800F24:
        return Theme.of(context).custom.poppinsWhiteW800F24;
      case AppTextStyle.interDisabledTextColorW400F14:
        return Theme.of(context).custom.interDisabledTextColorW400F14;
      case AppTextStyle.interDisabledTextColorW800F10:
        return Theme.of(context).custom.interDisabledTextColorW800F10;
      case AppTextStyle.interWhiteW700F14:
        return Theme.of(context).custom.interWhiteW700F14;
      case AppTextStyle.wrokSansWhiteW800F128:
        return Theme.of(context).custom.wrokSansWhiteW800F128;
      case AppTextStyle.wrokSansGrey300W700F60:
        return Theme.of(context).custom.wrokSansGrey300W700F60;
      case AppTextStyle.interGray200W400F14:
        return Theme.of(context).custom.interGray200W400F14;
      case AppTextStyle.interWhiteW800F36:
        return Theme.of(context).custom.interWhiteW800F36;
      case AppTextStyle.interGrey300W400F14:
        return Theme.of(context).custom.interGrey300W400F14;
      case AppTextStyle.poppinsGrey300W800F14:
        return Theme.of(context).custom.poppinsGrey300W800F14;
      case AppTextStyle.interWhiteW200F14:
        return Theme.of(context).custom.interWhiteW200F14;
      case AppTextStyle.poppinsWhiteW800F14:
        return Theme.of(context).custom.poppinsWhiteW800F14;
      case AppTextStyle.poppinsWhiteW700F16:
        return Theme.of(context).custom.poppinsWhiteW700F16;
      case AppTextStyle.interWhiteW700F12:
        return Theme.of(context).custom.interWhiteW700F12;
      case AppTextStyle.poppinsWhiteW800F54:
        return Theme.of(context).custom.poppinsWhiteW800F54;
      case AppTextStyle.interWhiteW500F14:
        return Theme.of(context).custom.interWhiteW500F14;
      case AppTextStyle.posteramaBalckW400F18:
        return Theme.of(context).custom.posteramaBalckW400F18;
      case AppTextStyle.poppinsBlackW800F24:
        return Theme.of(context).custom.poppinsBlackW800F24;
      case AppTextStyle.poppinsBlackW800F32:
        return Theme.of(context).custom.poppinsBlackW800F32;
      case AppTextStyle.poppinsWhiteW500F14:
        return Theme.of(context).custom.poppinsWhiteW500F14;
      case AppTextStyle.poppinsBlackW500F14:
        return Theme.of(context).custom.poppinsBlackW500F14;
      case AppTextStyle.interWhiteW500F28:
        return Theme.of(context).custom.interWhiteW500F28;
      case AppTextStyle.interBlackW700F14:
        return Theme.of(context).custom.interBlackW700F14;
      case AppTextStyle.interWhiteW400F17:
        return Theme.of(context).custom.interWhiteW400F17;
      case AppTextStyle.interWhiteW400F14:
        return Theme.of(context).custom.interWhiteW400F14;
      case AppTextStyle.interGray400W600F12:
        return Theme.of(context).custom.interGray400W600F12;
      case AppTextStyle.poppinsWhiteW600F20:
        return Theme.of(context).custom.poppinsWhiteW600F20;
      case AppTextStyle.poppinsWhiteW300F12:
        return Theme.of(context).custom.poppinsWhiteW300F12;
      case AppTextStyle.poppinsWhiteW400F10:
        return Theme.of(context).custom.poppinsWhiteW400F10;
      case AppTextStyle.interDimGrayW500F16:
        return Theme.of(context).custom.interDimGrayW500F16;
      case AppTextStyle.poppinsBlackW800F14:
        return Theme.of(context).custom.poppinsBlackW800F14;
      case AppTextStyle.poppinsDisabledTextColor2W500F14:
        return Theme.of(context).custom.poppinsDisabledTextColor2W500F14;
      case AppTextStyle.interBodyTextColorW400F14:
        return Theme.of(context).custom.interBodyTextColorW400F14;
      case AppTextStyle.poppinsWhiteW700F14:
        return Theme.of(context).custom.poppinsWhiteW700F14;
      case AppTextStyle.poppinsWhiteW700F12:
        return Theme.of(context).custom.poppinsWhiteW700F12;
      case AppTextStyle.interTitleTextColorW500F20:
        return Theme.of(context).custom.interTitleTextColorW500F20;
      case AppTextStyle.poppinsBlackW900F14:
        return Theme.of(context).custom.poppinsBlackW900F14;
      case AppTextStyle.poppinsPrimaryW600F14:
        return Theme.of(context).custom.poppinsPrimaryW600F14;
      case AppTextStyle.interWhiteW700F8:
        return Theme.of(context).custom.interWhiteW700F8;
      case AppTextStyle.poppinsBlack80W400F8:
        return Theme.of(context).custom.poppinsBlack80W400F8;
      case AppTextStyle.poppinsBlackW800F20:
        return Theme.of(context).custom.poppinsBlackW800F20;
      case AppTextStyle.poppinsWhiteW800F44:
        return Theme.of(context).custom.poppinsWhiteW800F44;
      case AppTextStyle.interWhiteW700F18:
        return Theme.of(context).custom.interWhiteW700F18;
      case AppTextStyle.interWhiteW700F30:
        return Theme.of(context).custom.interWhiteW700F30;
      case AppTextStyle.interWhiteW700F60:
        return Theme.of(context).custom.interWhiteW700F60;
      case AppTextStyle.interTitleTextColorW500F14:
        return Theme.of(context).custom.interTitleTextColorW500F14;
      case AppTextStyle.poppinstitleTextColorW400F18:
        return Theme.of(context).custom.poppinstitleTextColorW400F18;
      case AppTextStyle.interBodyTextColoW500F12:
        return Theme.of(context).custom.interBodyTextColoW500F12;
      case AppTextStyle.interTitleTextColorW700F14:
        return Theme.of(context).custom.interTitleTextColorW700F14;
      case AppTextStyle.poppinsBlackW900F18:
        return Theme.of(context).custom.poppinsBlackW900F18;
      case AppTextStyle.poppinsBlackW400F10:
        return Theme.of(context).custom.poppinsBlackW400F10;
      case AppTextStyle.poppinsBlackW600F10:
        return Theme.of(context).custom.poppinsBlackW600F10;
      case AppTextStyle.poppinsbuttonTertiaryColorW400F16:
        return Theme.of(context).custom.poppinsbuttonTertiaryColorW400F16;
      case AppTextStyle.interbuttonTertiaryColorW700F16:
        return Theme.of(context).custom.interbuttonTertiaryColorW700F16;
      case AppTextStyle.interGrey700W700F14:
        return Theme.of(context).custom.interGrey700W700F14;
      case AppTextStyle.interDimGrayW400F14:
        return Theme.of(context).custom.interDimGrayW400F14;
      case AppTextStyle.interGray700w400f10:
        return Theme.of(context).custom.interGray700w400f10;
      case AppTextStyle.interWhiteW800F16:
        return Theme.of(context).custom.interWhiteW800F16;
      case AppTextStyle.poppinsPrimaryW700F14:
        return Theme.of(context).custom.poppinsPrimaryW700F14;
      case AppTextStyle.interWhiteW800F12:
        return Theme.of(context).custom.interWhiteW800F12;
      case AppTextStyle.poppinsWhiteW600F16:
        return Theme.of(context).custom.poppinsWhiteW600F16;
      case AppTextStyle.poppinsWhiteW300F16:
        return Theme.of(context).custom.poppinsWhiteW300F16;
      case AppTextStyle.poppinsWhite60W400F10:
        return Theme.of(context).custom.poppinsWhite60W400F10;
      case AppTextStyle.poppinsDarkPurpleW800F16:
        return Theme.of(context).custom.poppinsDarkPurpleW800F16;
      default:
        return Theme.of(context).custom.blackW500F24;
    }
  }

  TextStyle _copyStyleWith({required TextStyle currentStyle}) {
    if (_modifiedStyle != null) {
      var modified = currentStyle.copyWith(
        background: _modifiedStyle?.background ?? currentStyle.background,
        debugLabel: _modifiedStyle?.debugLabel ?? currentStyle.debugLabel,
        decoration: _modifiedStyle?.decoration ?? currentStyle.decoration,
        decorationColor:
            _modifiedStyle?.decorationColor ?? currentStyle.decorationColor,
        decorationStyle:
            _modifiedStyle?.decorationStyle ?? currentStyle.decorationStyle,
        decorationThickness: _modifiedStyle?.decorationThickness ??
            currentStyle.decorationThickness,
        leadingDistribution: _modifiedStyle?.leadingDistribution ??
            currentStyle.leadingDistribution,
        shadows: _modifiedStyle?.shadows ?? currentStyle.shadows,
        fontSize: _modifiedStyle?.fontSize ?? currentStyle.fontSize,
        fontStyle: _modifiedStyle?.fontStyle ?? currentStyle.fontStyle,
        wordSpacing: _modifiedStyle?.wordSpacing ?? currentStyle.wordSpacing,
        letterSpacing:
            _modifiedStyle?.letterSpacing ?? currentStyle.letterSpacing,
        backgroundColor:
            _modifiedStyle?.backgroundColor ?? currentStyle.backgroundColor,
        color: _modifiedStyle?.color ?? currentStyle.color,
        fontFamily: _modifiedStyle?.fontFamily ?? currentStyle.fontFamily,
        fontFamilyFallback: _modifiedStyle?.fontFamilyFallback ??
            currentStyle.fontFamilyFallback,
        fontFeatures: _modifiedStyle?.fontFeatures ?? currentStyle.fontFeatures,
        fontWeight: _modifiedStyle?.fontWeight ?? currentStyle.fontWeight,
        foreground: _modifiedStyle?.foreground ?? currentStyle.foreground,
        height: _modifiedStyle?.height ?? currentStyle.height,
        inherit: _modifiedStyle?.inherit ?? currentStyle.inherit,
        locale: _modifiedStyle?.locale ?? currentStyle.locale,
        overflow: _modifiedStyle?.overflow ?? currentStyle.overflow,
        textBaseline: _modifiedStyle?.textBaseline ?? currentStyle.textBaseline,
      );
      return modified;
    }
    return currentStyle;
  }

  @override
  Widget build(BuildContext context) {
    var appStyle = getStyle(context: context, style: style);
    var modifiedStyle = _copyStyleWith(currentStyle: appStyle);

    return Text(
      isTranslated ? easy.tr(title) : title,
      textAlign: textAlign,
      textScaleFactor: textScaleFactor ?? 1,
      style: modifiedStyle,
      key: key,
      strutStyle: strutStyle,
      textDirection: textDirection,
      locale: locale,
      softWrap: softWrap,
      overflow: overflow,
      maxLines: maxLines,
      semanticsLabel: semanticsLabel,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
    );
  }
}
