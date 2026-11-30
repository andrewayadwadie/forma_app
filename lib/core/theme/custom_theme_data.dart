import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class ICustomThemeData {
  TextStyle get blackW500F24;
  TextStyle get whiteW800F16;
  TextStyle get interPrimaryW400F17;
  TextStyle get poppinsBlackW500F17;
  TextStyle get interBlueW400F13;
  TextStyle get poppinsBlackW400F22;
  TextStyle get poppinsBlackW400F14;
  TextStyle get poppinsBlackW500F22;
  TextStyle get poppinsBlackW500F16;
  TextStyle get poppinsBlackW900F28;
  TextStyle get interBlackW400F14;
  TextStyle get interBlackW600F20;
  TextStyle get interBlackW400F17;
  TextStyle get interBlueW400F15;
  TextStyle get poppinsWhiteW500F17;
  TextStyle get poppinsBlackW600F20;
  TextStyle get interPrimaryW800F16;
  TextStyle get poppinsDimGrayW500F10;
  TextStyle get poppinsDimGrayW400F8;
  TextStyle get interBlackW800F24;
  TextStyle get interMediumGrayW700F16;
  TextStyle get interPrimaryW700F16;
  TextStyle get interRedW400F14;
  TextStyle get interBlackW700F16;
  TextStyle get poppinsPrimaryW800F10;
  TextStyle get poppinsPrimaryW400F8;
  TextStyle get interBlackW700F24;
  TextStyle get interBlackW800F14;
  TextStyle get interNavGaryColorW600F10;
  TextStyle get interPrimaryW800F10;
  TextStyle get interDisabledTextColorW400F14;
  TextStyle get poppinsWhiteW800F24;
  TextStyle get interDisabledTextColorW800F10;
  TextStyle get interWhiteW700F14;
  TextStyle get wrokSansGrey300W700F60;
  TextStyle get wrokSansWhiteW800F128;
  TextStyle get interGray200W400F14;
  TextStyle get interWhiteW800F36;
  TextStyle get poppinsGrey300W800F14;
  TextStyle get interGrey300W400F14;
  TextStyle get interWhiteW200F14;
  TextStyle get poppinsWhiteW800F14;
  TextStyle get poppinsWhiteW700F16;
  TextStyle get interWhiteW700F12;
  TextStyle get interWhiteW500F14;
  TextStyle get poppinsWhiteW800F54;
  TextStyle get posteramaBalckW400F18;
  TextStyle get poppinsBlackW800F24;
  TextStyle get poppinsWhiteW500F14;
  TextStyle get poppinsBlackW500F14;
  TextStyle get interWhiteW500F28;
  TextStyle get interBlackW700F14;
  TextStyle get interWhiteW400F17;
  TextStyle get interGray400W600F12;
  TextStyle get poppinsWhiteW600F20;
  TextStyle get poppinsWhiteW300F12;
  TextStyle get poppinsWhiteW400F10;
  TextStyle get interDimGrayW500F16;
  TextStyle get poppinsBlackW800F14;
  TextStyle get poppinsDisabledTextColor2W500F14;
  TextStyle get interBodyTextColorW400F14;
  TextStyle get poppinsWhiteW700F14;
  TextStyle get poppinsWhiteW700F12;
  TextStyle get interTitleTextColorW500F20;
  TextStyle get poppinsBlackW900F14;
  TextStyle get poppinsPrimaryW600F14;
  TextStyle get interWhiteW700F8;
  TextStyle get poppinsBlack80W400F8;
  TextStyle get poppinsBlackW800F20;
  TextStyle get poppinsWhiteW800F44;
  TextStyle get interWhiteW700F18;
  TextStyle get interWhiteW700F30;
  TextStyle get interWhiteW700F60;
  TextStyle get interTitleTextColorW500F14;
  TextStyle get poppinstitleTextColorW400F18;
  TextStyle get interBodyTextColoW500F12;
  TextStyle get interTitleTextColorW700F14;
  TextStyle get poppinsBlackW900F18;
  TextStyle get poppinsBlackW400F10;
  TextStyle get poppinsBlackW600F10;
  TextStyle get poppinsbuttonTertiaryColorW400F16;
  TextStyle get interbuttonTertiaryColorW700F16;
  TextStyle get interGrey700W700F14;
  TextStyle get interDimGrayW400F14;
  TextStyle get interGray700w400f10;
  TextStyle get interWhiteW800F16;
  TextStyle get poppinsPrimaryW700F14;
  TextStyle get interWhiteW800F12;
  TextStyle get poppinsWhiteW600F16;
  TextStyle get poppinsWhiteW300F16;
  TextStyle get poppinsWhite60W400F10;
  TextStyle get poppinsDarkPurpleW800F16;
  TextStyle get interWhiteW400F14;
  TextStyle get poppinsBlackW800F32;
}

class CustomLightTheme implements ICustomThemeData {
  CustomLightTheme._();

  static CustomLightTheme shared = CustomLightTheme._();

  @override
  TextStyle get blackW500F24 => GoogleFonts.inter(
        color: Colors.black,
        fontWeight: FontWeight.w500,
        fontSize: 24,
      );

  @override
  // TODO: implement whiteW800F16
  TextStyle get whiteW800F16 => GoogleFonts.inter(
        color: Colors.white,
        fontWeight: FontWeight.w800,
        fontSize: 16,
      );

  @override
  // TODO: implement interPrimaryW400F17
  TextStyle get interPrimaryW400F17 => GoogleFonts.inter(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w800,
        fontSize: 17,
      );

  @override
  // TODO: implement poppinsBlackW500F17
  TextStyle get poppinsBlackW500F17 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontSize: 17,
      );

  @override
  // TODO: implement interBlueW400F13
  TextStyle get interBlueW400F13 => GoogleFonts.poppins(
        color: AppColors.blue,
        fontWeight: FontWeight.w500,
        fontSize: 13,
      );

  @override
  // TODO: implement poppinsBlackW400F22
  TextStyle get poppinsBlackW400F22 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontSize: 22,
      );

  @override
  // TODO: implement poppinsBlackW400F14
  TextStyle get poppinsBlackW400F14 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontSize: 14,
      );

  @override
  // TODO: implement poppinsBlackW500F22
  TextStyle get poppinsBlackW500F22 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontSize: 22,
      );

  @override
  // TODO: implement poppinsBlackW500F16
  TextStyle get poppinsBlackW500F16 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      );

  @override
  // TODO: implement poppinsBlackW900F28
  TextStyle get poppinsBlackW900F28 => GoogleFonts.poppins(
      color: AppColors.black,
      fontWeight: FontWeight.w900,
      fontSize: 28,
      fontStyle: FontStyle.italic);

  @override
  // TODO: implement interBlackW400F14
  TextStyle get interBlackW400F14 => GoogleFonts.inter(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontSize: 14,
      );

  @override
  // TODO: implement interBlackW600F20
  TextStyle get interBlackW600F20 => GoogleFonts.inter(
        color: AppColors.black,
        fontWeight: FontWeight.w600,
        fontSize: 20,
      );

  @override
  // TODO: implement interBlackW400F17
  TextStyle get interBlackW400F17 => GoogleFonts.inter(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontSize: 17,
      );

  @override
  // TODO: implement interBlueW400F17
  TextStyle get interBlueW400F15 => GoogleFonts.poppins(
        color: AppColors.blue,
        fontWeight: FontWeight.w400,
        fontSize: 15,
      );

  @override
  // TODO: implement poppinsWhiteW500F17
  TextStyle get poppinsWhiteW500F17 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w500,
        fontSize: 17,
      );

  @override
  // TODO: implement poppinsWhiteW500F16
  TextStyle get poppinsBlackW600F20 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontSize: 20,
      );

  @override
  // TODO: implement interPrimaryW800F16
  TextStyle get interPrimaryW800F16 => GoogleFonts.inter(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w800,
        fontSize: 16,
      );

  @override
  // TODO: implement poppinsDimGrayW500F10
  TextStyle get poppinsDimGrayW500F10 => GoogleFonts.inter(
        color: AppColors.dimGrey,
        fontWeight: FontWeight.w500,
        fontSize: 10.sp,
        height: 1.5.sp,
      );

  @override
  // TODO: implement poppinsDimGrayW400F8
  TextStyle get poppinsDimGrayW400F8 => GoogleFonts.inter(
        color: AppColors.dimGrey,
        fontWeight: FontWeight.w400,
        fontSize: 8.sp,
        height: 1.2.sp,
      );

  @override
  // TODO: implement interBlackW800F24
  TextStyle get interBlackW800F24 => GoogleFonts.inter(
        color: AppColors.black,
        fontWeight: FontWeight.w800,
        fontSize: 24.sp,
        height: 2.9.sp,
      );

  @override
  // TODO: implement interMediumGrayW700F16
  TextStyle get interMediumGrayW700F16 => GoogleFonts.inter(
        color: AppColors.mediumGrey,
        fontWeight: FontWeight.w700,
        fontSize: 16.sp,
        height: 2.4.sp,
      );

  @override
  // TODO: implement interPrimaryW700F16
  TextStyle get interPrimaryW700F16 => GoogleFonts.inter(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w700,
        fontSize: 16.sp,
        height: 2.4.sp,
      );

  @override
  // TODO: implement interRedW400F14
  TextStyle get interRedW400F14 => GoogleFonts.inter(
        color: AppColors.red,
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
        height: 2.sp,
      );

  @override
  // TODO: implement interBlackW700F16
  TextStyle get interBlackW700F16 => GoogleFonts.inter(
        color: AppColors.black,
        fontWeight: FontWeight.w700,
        fontSize: 16.sp,
        height: 2.4.sp,
      );

  @override
  // TODO: implement poppinsPrimaryW800F10
  TextStyle get poppinsPrimaryW800F10 => GoogleFonts.poppins(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w700,
        fontSize: 10.sp,
        height: 1.5.sp,
      );

  @override
  // TODO: implement poppinsPrimaryW400F8
  TextStyle get poppinsPrimaryW400F8 => GoogleFonts.poppins(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w400,
        fontSize: 8.sp,
        height: 1.2.sp,
      );

  @override
  // TODO: implement interBlackW700F24
  TextStyle get interBlackW700F24 => GoogleFonts.inter(
        color: AppColors.black,
        fontWeight: FontWeight.w700,
        fontSize: 24.sp,
        height: 3.sp,
      );

  @override
  // TODO: implement interBlackW800F14
  TextStyle get interBlackW800F14 => GoogleFonts.inter(
        color: AppColors.black.withValues(alpha: 0.4),
        fontWeight: FontWeight.w800,
        fontSize: 14.sp,
        height: 2.sp,
      );

  @override
  // TODO: implement interNavGaryColorW600F10
  TextStyle get interNavGaryColorW600F10 => GoogleFonts.inter(
        color: AppColors.navGeryColor,
        fontWeight: FontWeight.w600,
        fontSize: 10.sp,
        height: 1.6.sp,
      );

  @override
  // TODO: implement interPrimaryW800F10
  TextStyle get interPrimaryW800F10 => GoogleFonts.inter(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w800,
        fontSize: 10.sp,
        height: 1.6.sp,
      );

  @override
  // TODO: implement interDisabledTextColorW700F14
  TextStyle get interDisabledTextColorW400F14 => GoogleFonts.inter(
        color: AppColors.disabledTextColor,
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsWhiteW800F24
  TextStyle get poppinsWhiteW800F24 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w800,
        fontSize: 24.sp,
      );

  @override
  // TODO: implement interDisabledTextColorW800F10
  TextStyle get interDisabledTextColorW800F10 => GoogleFonts.inter(
        color: AppColors.disabledTextColor,
        fontWeight: FontWeight.w800,
        fontSize: 10.sp,
      );

  @override
  // TODO: implement interWhiteW700F14
  TextStyle get interWhiteW700F14 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w700,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement wrokSansGrey300W700F60
  TextStyle get wrokSansGrey300W700F60 => GoogleFonts.workSans(
        color: AppColors.grey300,
        fontWeight: FontWeight.w700,
        fontSize: 60.sp,
      );

  @override
  // TODO: implement wrokSansWhiteW800F128
  TextStyle get wrokSansWhiteW800F128 => GoogleFonts.workSans(
        color: AppColors.white,
        fontWeight: FontWeight.w800,
        fontSize: 128.sp,
      );

  @override
  // TODO: implement interGray200W400F14
  TextStyle get interGray200W400F14 => GoogleFonts.inter(
        color: AppColors.grey200,
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement interWhiteW800F36
  TextStyle get interWhiteW800F36 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w800,
        fontSize: 36.sp,
      );

  @override
  // TODO: implement poppinsGreyW800F14
  TextStyle get poppinsGrey300W800F14 => GoogleFonts.poppins(
        color: AppColors.grey300,
        fontWeight: FontWeight.w800,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement interGrey300W400F14
  TextStyle get interGrey300W400F14 => GoogleFonts.poppins(
        color: AppColors.grey300,
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement interWhiteW200F14
  TextStyle get interWhiteW200F14 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w200,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsWhiteW800F14
  TextStyle get poppinsWhiteW800F14 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w800,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsWhiteW700F16
  TextStyle get poppinsWhiteW700F16 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w700,
        fontSize: 16.sp,
      );

  @override
  // TODO: implement interWhiteW700F12
  TextStyle get interWhiteW700F12 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w700,
        fontSize: 12.sp,
      );

  @override
  // TODO: implement poppinsWhiteW800F54
  TextStyle get poppinsWhiteW800F54 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w800,
        fontSize: 54.sp,
      );

  @override
  // TODO: implement interWhiteW500F14
  TextStyle get interWhiteW500F14 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w500,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement posteramaBalckW400F18
  TextStyle get posteramaBalckW400F18 => GoogleFonts.inter(
        color: AppColors.black,
        fontWeight: FontWeight.w800,
        fontSize: 20.sp,
      );

  @override
  // TODO: implement poppinsBlackW800F24
  TextStyle get poppinsBlackW800F24 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w800,
        fontSize: 24.sp,
      );

  @override
  // TODO: implement poppinsBlackW500F14
  TextStyle get poppinsBlackW500F14 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w500,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsWhiteW500F14
  TextStyle get poppinsWhiteW500F14 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w500,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement interWhiteW500F28
  TextStyle get interWhiteW500F28 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w500,
        fontSize: 28.sp,
      );

  @override
  // TODO: implement interBlackW700F14
  TextStyle get interBlackW700F14 => GoogleFonts.inter(
        color: AppColors.black,
        fontWeight: FontWeight.w700,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement interWhiteW400F17
  TextStyle get interWhiteW400F17 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w400,
        fontSize: 17.sp,
      );

  @override
  // TODO: implement interGrayW600F12
  TextStyle get interGray400W600F12 => GoogleFonts.inter(
        color: AppColors.grey400,
        fontWeight: FontWeight.w600,
        fontSize: 12.sp,
      );

  @override
  // TODO: implement poppinsWhiteW600F20
  TextStyle get poppinsWhiteW600F20 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w600,
        fontSize: 20.sp,
      );

  @override
  // TODO: implement poppinsWhiteW300F12
  TextStyle get poppinsWhiteW300F12 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w300,
        fontSize: 12.sp,
      );

  @override
  // TODO: implement poppinsWhiteW400F10
  TextStyle get poppinsWhiteW400F10 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w400,
        fontSize: 10.sp,
      );

  @override
  // TODO: implement interDimGrayW500F16
  TextStyle get interDimGrayW500F16 => GoogleFonts.inter(
        color: AppColors.dimGrey,
        fontWeight: FontWeight.w500,
        fontSize: 16.sp,
      );

  @override
  // TODO: implement poppinsBlackW800F14
  TextStyle get poppinsBlackW800F14 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w800,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsDisabledTextColor2W500F14
  TextStyle get poppinsDisabledTextColor2W500F14 => GoogleFonts.poppins(
        color: AppColors.disabledTextColor2,
        fontWeight: FontWeight.w800,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement interBodyTextColorW400F14
  TextStyle get interBodyTextColorW400F14 => GoogleFonts.inter(
        color: AppColors.bodyTextColor,
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsWhiteW700F14
  TextStyle get poppinsWhiteW700F14 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w700,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsWhiteW700F12
  TextStyle get poppinsWhiteW700F12 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w700,
        fontSize: 12.sp,
      );

  @override
  // TODO: implement interTitleTextColorW500F20
  TextStyle get interTitleTextColorW500F20 => GoogleFonts.inter(
        color: AppColors.titleTextColor,
        fontWeight: FontWeight.w500,
        fontSize: 20.sp,
      );

  @override
  // TODO: implement poppinsBlackW900F14
  TextStyle get poppinsBlackW900F14 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w900,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsPrimaryW600F14
  TextStyle get poppinsPrimaryW600F14 => GoogleFonts.poppins(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w600,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement interWhiteW700F8
  TextStyle get interWhiteW700F8 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w700,
        fontSize: 8.sp,
      );

  @override
  // TODO: implement poppinsBlack80W400F8
  TextStyle get poppinsBlack80W400F8 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontSize: 8.sp,
      );

  @override
  // TODO: implement poppinsBlackW800F20
  TextStyle get poppinsBlackW800F20 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontSize: 20.sp,
      );

  @override
  // TODO: implement poppinsWhiteW800F44
  TextStyle get poppinsWhiteW800F44 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w900,
        fontSize: 44.sp,
      );

  @override
  // TODO: implement interWhiteW700F18
  TextStyle get interWhiteW700F18 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w700,
        fontSize: 18.sp,
      );

  @override
  // TODO: implement interTitleTextColorW500F14
  TextStyle get interTitleTextColorW500F14 => GoogleFonts.inter(
        color: AppColors.titleTextColor,
        fontWeight: FontWeight.w500,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinstitleTextColorW400F18
  TextStyle get poppinstitleTextColorW400F18 => GoogleFonts.poppins(
        color: AppColors.titleTextColor,
        fontWeight: FontWeight.w400,
        fontSize: 18.sp,
      );

  @override
  // TODO: implement interBodyTextColoW500F12
  TextStyle get interBodyTextColoW500F12 => GoogleFonts.poppins(
        color: AppColors.bodyTextColor,
        fontWeight: FontWeight.w500,
        fontSize: 12.sp,
      );

  @override
  // TODO: implement interTitleTextColorW700F14
  TextStyle get interTitleTextColorW700F14 => GoogleFonts.inter(
        color: AppColors.titleTextColor,
        fontWeight: FontWeight.w700,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsBlackW900F18
  TextStyle get poppinsBlackW900F18 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w900,
        fontSize: 18.sp,
      );

  @override
  // TODO: implement poppinsBlackW400F10
  TextStyle get poppinsBlackW400F10 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w400,
        fontSize: 10.sp,
      );

  @override
  // TODO: implement poppinsBlackW600F10
  TextStyle get poppinsBlackW600F10 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w600,
        fontSize: 10.sp,
      );

  @override
  // TODO: implement poppinsbuttonTertiaryColorW400F16
  TextStyle get poppinsbuttonTertiaryColorW400F16 => GoogleFonts.poppins(
        color: AppColors.buttonTertiaryColor,
        fontWeight: FontWeight.w400,
        fontSize: 16.sp,
      );

  @override
  // TODO: implement interbuttonTertiaryColorW700F16
  TextStyle get interbuttonTertiaryColorW700F16 => GoogleFonts.inter(
        color: AppColors.buttonTertiaryColor,
        fontWeight: FontWeight.w700,
        fontSize: 16.sp,
      );

  @override
  // TODO: implement interDimGrayW400F14
  TextStyle get interDimGrayW400F14 => GoogleFonts.inter(
      color: AppColors.dimGrey,
      fontWeight: FontWeight.w400,
      fontSize: 14.sp,
      height: 2);

  @override
  // TODO: implement interGrey700W700F14
  TextStyle get interGrey700W700F14 => GoogleFonts.inter(
      color: AppColors.grey700,
      fontWeight: FontWeight.w700,
      fontSize: 14.sp,
      height: 2);

  @override
  // TODO: implement interGray700w400f10
  TextStyle get interGray700w400f10 => GoogleFonts.inter(
      color: AppColors.grey700,
      fontWeight: FontWeight.w400,
      fontSize: 10.sp,
      height: 1.4);

  @override
  // TODO: implement interWhiteW800F16
  TextStyle get interWhiteW800F16 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w800,
        fontSize: 16.sp,
      );

  @override
  // TODO: implement poppinsPrimaryW700F14
  TextStyle get poppinsPrimaryW700F14 => GoogleFonts.poppins(
        color: AppColors.primaryColor,
        fontWeight: FontWeight.w700,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement interWhiteW800F12
  TextStyle get interWhiteW800F12 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w800,
        fontSize: 12.sp,
      );

  @override
  // TODO: implement poppinsWhiteW300F16
  TextStyle get poppinsWhiteW300F16 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w300,
        fontSize: 16.sp,
      );

  @override
  // TODO: implement poppinsWhiteW600F16
  TextStyle get poppinsWhiteW600F16 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w600,
        fontSize: 16.sp,
      );

  @override
  // TODO: implement poppinsWhite60W400F10
  TextStyle get poppinsWhite60W400F10 => GoogleFonts.poppins(
        color: AppColors.white.withValues(alpha: 0.6),
        fontWeight: FontWeight.w400,
        fontSize: 10.sp,
      );

  @override
  // TODO: implement poppinsDarkPurpleW800F16
  TextStyle get poppinsDarkPurpleW800F16 => GoogleFonts.poppins(
        color: AppColors.darkPurple,
        fontWeight: FontWeight.w800,
        fontSize: 16.sp,
      );

  @override
  // TODO: implement interWhiteW700F30
  TextStyle get interWhiteW700F30 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w800,
        fontSize: 30.sp,
      );
  @override
  // TODO: implement interWhiteW700F60
  TextStyle get interWhiteW700F60 => GoogleFonts.poppins(
        color: AppColors.white,
        fontWeight: FontWeight.w800,
        fontSize: 60.sp,
      );

  @override
  // TODO: implement interWhiteW400F14
  TextStyle get interWhiteW400F14 => GoogleFonts.inter(
        color: AppColors.white,
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
      );

  @override
  // TODO: implement poppinsBlackW800F32
  TextStyle get poppinsBlackW800F32 => GoogleFonts.poppins(
        color: AppColors.black,
        fontWeight: FontWeight.w800,
        fontSize: 32.sp,
      );
}

class CustomDarkTheme implements ICustomThemeData {
  CustomDarkTheme._();

  static CustomLightTheme shared = CustomLightTheme._();

  @override
  TextStyle get blackW500F24 => const TextStyle(
      color: Colors.black, fontWeight: FontWeight.w500, fontSize: 24);

  @override
  // TODO: implement whiteW800F16
  TextStyle get whiteW800F16 => throw UnimplementedError();

  @override
  // TODO: implement interPrimaryW400F17
  TextStyle get interPrimaryW400F17 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW500F17
  TextStyle get poppinsBlackW500F17 => throw UnimplementedError();

  @override
  // TODO: implement interBlueW400F13
  TextStyle get interBlueW400F13 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW400F22
  TextStyle get poppinsBlackW400F22 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW400F14
  TextStyle get poppinsBlackW400F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW500F22
  TextStyle get poppinsBlackW500F22 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW500F16
  TextStyle get poppinsBlackW500F16 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW900F28
  TextStyle get poppinsBlackW900F28 => throw UnimplementedError();

  @override
  // TODO: implement interBlackW400F14
  TextStyle get interBlackW400F14 => throw UnimplementedError();

  @override
  // TODO: implement interBlackW600F20
  TextStyle get interBlackW600F20 => throw UnimplementedError();

  @override
  // TODO: implement interBlackW400F17
  TextStyle get interBlackW400F17 => throw UnimplementedError();

  @override
  // TODO: implement interBlueW400F17
  TextStyle get interBlueW400F15 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW500F17
  TextStyle get poppinsWhiteW500F17 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW600F20
  TextStyle get poppinsBlackW600F20 => throw UnimplementedError();

  @override
  // TODO: implement interPrimaryW800F16
  TextStyle get interPrimaryW800F16 => throw UnimplementedError();

  @override
  // TODO: implement poppinsDimGrayW500F10
  TextStyle get poppinsDimGrayW500F10 => throw UnimplementedError();

  @override
  // TODO: implement poppinsDimGrayW400F8
  TextStyle get poppinsDimGrayW400F8 => throw UnimplementedError();

  @override
  // TODO: implement interBlackW800F24
  TextStyle get interBlackW800F24 => throw UnimplementedError();

  @override
  // TODO: implement interMediumGrayW700F16
  TextStyle get interMediumGrayW700F16 => throw UnimplementedError();

  @override
  // TODO: implement interPrimaryW700F16
  TextStyle get interPrimaryW700F16 => throw UnimplementedError();

  @override
  // TODO: implement interRedW400F14
  TextStyle get interRedW400F14 => throw UnimplementedError();

  @override
  // TODO: implement interBlackW700F16
  TextStyle get interBlackW700F16 => throw UnimplementedError();

  @override
  // TODO: implement poppinsPrimaryW800F10
  TextStyle get poppinsPrimaryW800F10 => throw UnimplementedError();

  @override
  // TODO: implement poppinsPrimaryW400F8
  TextStyle get poppinsPrimaryW400F8 => throw UnimplementedError();

  @override
  // TODO: implement interBlackW700F24
  TextStyle get interBlackW700F24 => throw UnimplementedError();

  @override
  // TODO: implement interBlackW800F14
  TextStyle get interBlackW800F14 => throw UnimplementedError();

  @override
  // TODO: implement interNavGaryColorW600F10
  TextStyle get interNavGaryColorW600F10 => throw UnimplementedError();

  @override
  // TODO: implement interPrimaryW800F10
  TextStyle get interPrimaryW800F10 => throw UnimplementedError();

  @override
  // TODO: implement interDisabledTextColorW400F14
  TextStyle get interDisabledTextColorW400F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW800F24
  TextStyle get poppinsWhiteW800F24 => throw UnimplementedError();

  @override
  // TODO: implement interDisabledTextColorW800F10
  TextStyle get interDisabledTextColorW800F10 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW700F14
  TextStyle get interWhiteW700F14 => throw UnimplementedError();

  @override
  // TODO: implement wrokSansGrey300W700F60
  TextStyle get wrokSansGrey300W700F60 => throw UnimplementedError();

  @override
  // TODO: implement wrokSansWhiteW800F128
  TextStyle get wrokSansWhiteW800F128 => throw UnimplementedError();

  @override
  // TODO: implement interGray200W400F14
  TextStyle get interGray200W400F14 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW800F36
  TextStyle get interWhiteW800F36 => throw UnimplementedError();

  @override
  // TODO: implement poppinsGreyW800F14
  TextStyle get poppinsGrey300W800F14 => throw UnimplementedError();

  @override
  // TODO: implement interGrey300W400F14
  TextStyle get interGrey300W400F14 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW200F14
  TextStyle get interWhiteW200F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW800F14
  TextStyle get poppinsWhiteW800F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW700F16
  TextStyle get poppinsWhiteW700F16 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW700F12
  TextStyle get interWhiteW700F12 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW800F54
  TextStyle get poppinsWhiteW800F54 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW500F14
  TextStyle get interWhiteW500F14 => throw UnimplementedError();

  @override
  // TODO: implement posteramaBalckW400F18
  TextStyle get posteramaBalckW400F18 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW800F24
  TextStyle get poppinsBlackW800F24 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW500F14
  TextStyle get poppinsBlackW500F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW500F14
  TextStyle get poppinsWhiteW500F14 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW500F28
  TextStyle get interWhiteW500F28 => throw UnimplementedError();

  @override
  // TODO: implement interBlackW700F14
  TextStyle get interBlackW700F14 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW400F17
  TextStyle get interWhiteW400F17 => throw UnimplementedError();

  @override
  // TODO: implement interGrayW600F12
  TextStyle get interGray400W600F12 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW600F20
  TextStyle get poppinsWhiteW600F20 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW300F12
  TextStyle get poppinsWhiteW300F12 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW400F10
  TextStyle get poppinsWhiteW400F10 => throw UnimplementedError();

  @override
  // TODO: implement interDimGrayW500F16
  TextStyle get interDimGrayW500F16 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW800F14
  TextStyle get poppinsBlackW800F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsDisabledTextColor2W500F14
  TextStyle get poppinsDisabledTextColor2W500F14 => throw UnimplementedError();

  @override
  // TODO: implement interBodyTextColorW400F14
  TextStyle get interBodyTextColorW400F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW700F14
  TextStyle get poppinsWhiteW700F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW700F12
  TextStyle get poppinsWhiteW700F12 => throw UnimplementedError();

  @override
  // TODO: implement interTitleTextColorW500F20
  TextStyle get interTitleTextColorW500F20 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW900F14
  TextStyle get poppinsBlackW900F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsPrimaryW600F14
  TextStyle get poppinsPrimaryW600F14 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW700F8
  TextStyle get interWhiteW700F8 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlack80W400F8
  TextStyle get poppinsBlack80W400F8 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW800F20
  TextStyle get poppinsBlackW800F20 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW800F44
  TextStyle get poppinsWhiteW800F44 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW700F18
  TextStyle get interWhiteW700F18 => throw UnimplementedError();

  @override
  // TODO: implement interTitleTextColorW500F14
  TextStyle get interTitleTextColorW500F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinstitleTextColorW400F18
  TextStyle get poppinstitleTextColorW400F18 => throw UnimplementedError();

  @override
  // TODO: implement interBodyTextColoW500F12
  TextStyle get interBodyTextColoW500F12 => throw UnimplementedError();

  @override
  // TODO: implement interTitleTextColorW700F14
  TextStyle get interTitleTextColorW700F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW900F18
  TextStyle get poppinsBlackW900F18 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW400F10
  TextStyle get poppinsBlackW400F10 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW600F10
  TextStyle get poppinsBlackW600F10 => throw UnimplementedError();

  @override
  // TODO: implement poppinsbuttonTertiaryColorW400F16
  TextStyle get poppinsbuttonTertiaryColorW400F16 => throw UnimplementedError();

  @override
  // TODO: implement interbuttonTertiaryColorW700F16
  TextStyle get interbuttonTertiaryColorW700F16 => throw UnimplementedError();

  @override
  // TODO: implement interDimGrayW400F14
  TextStyle get interDimGrayW400F14 => throw UnimplementedError();

  @override
  // TODO: implement interGrey700W700F14
  TextStyle get interGrey700W700F14 => throw UnimplementedError();

  @override
  // TODO: implement interGray700w400f10
  TextStyle get interGray700w400f10 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW800F16
  TextStyle get interWhiteW800F16 => throw UnimplementedError();

  @override
  // TODO: implement poppinsPrimaryW700F14
  TextStyle get poppinsPrimaryW700F14 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW800F12
  TextStyle get interWhiteW800F12 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW300F16
  TextStyle get poppinsWhiteW300F16 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhiteW600F16
  TextStyle get poppinsWhiteW600F16 => throw UnimplementedError();

  @override
  // TODO: implement poppinsWhite60W400F10
  TextStyle get poppinsWhite60W400F10 => throw UnimplementedError();

  @override
  // TODO: implement poppinsDarkPurpleW800F16
  TextStyle get poppinsDarkPurpleW800F16 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW700F30
  TextStyle get interWhiteW700F30 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW400F14
  TextStyle get interWhiteW400F14 => throw UnimplementedError();

  @override
  // TODO: implement poppinsBlackW800F32
  TextStyle get poppinsBlackW800F32 => throw UnimplementedError();

  @override
  // TODO: implement interWhiteW700F60
  TextStyle get interWhiteW700F60 => throw UnimplementedError();
}
