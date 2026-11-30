import 'package:material_ui/material_ui.dart';
import '../../../../../../core/constants/app_images.dart';
import '../../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../../generated/translations.g.dart';

class EducationDetailsHeaderBuilder extends StatelessWidget {
  const EducationDetailsHeaderBuilder({super.key, required this.fullAccess});
  final bool fullAccess;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Image.asset(AppTestImages.userAvatar),
      title: AppText(
        title: "Beach Body Blitz.",
        style: AppTextStyle.poppinsBlackW900F14,
      ),
      subtitle: AppText(
        title: fullAccess ? LocaleKeys.full_access : LocaleKeys.free_trail,
        style: AppTextStyle.poppinsPrimaryW600F14,
      ),
    );
  }
}
