import '../constants/app_images.dart';

enum PhoneProvidersEnum {
  etisalat(
    icon: AppImages.etisalatIcon,
    key: "011", // Etisalat Egypt prefix
  ),
  orange(
    icon: AppImages.orangeIcon,
    key: "012", // Orange Egypt prefix
  ),
  vodafone(
    icon: AppImages.vodafoneIcon,
    key: "010", // Vodafone Egypt prefix
  ),
  we(
    icon: AppImages.weIcon,
    key: "015", // WE Egypt prefix
  );

  final String icon;
  final String key;
  const PhoneProvidersEnum({required this.icon, required this.key});
}
