import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';

import '/core/shared_widgets/rounded_image.dart';
import 'app_button.dart';

class IconWidget extends StatelessWidget {
  final IconConfig iconConfig;

  const IconWidget({super.key, required this.iconConfig});

  @override
  Widget build(BuildContext context) {
    return RotatedBox(
      quarterTurns: iconConfig.quarterTurns ?? 0,
      child: GestureDetector(
        onTap: iconConfig.onTap,
        child: Container(
          height: iconConfig.height,
          width: iconConfig.width,
          decoration: BoxDecoration(
              color: iconConfig.bkcolor,
              shape: iconConfig.isCircle == true
                  ? BoxShape.circle
                  : BoxShape.rectangle,
              image: iconConfig.iconType == ImageTypes.network
                  ? DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(
                        iconConfig.name,
                      ))
                  : null),
          padding: iconConfig.padding,
          child: _buildChild(),
        ),
      ),
    );
  }

  Widget? _buildChild() {
    if (iconConfig.iconType != ImageTypes.network) {
      return iconConfig.name.endsWith(".svg")
          ? SvgPicture.asset(
              iconConfig.name,
              colorFilter: iconConfig.color == null
                  ? null
                  : ColorFilter.mode(iconConfig.color!, BlendMode.srcIn),
              height: iconConfig.height,
              width: iconConfig.width,
            )
          : Image.asset(
              iconConfig.name,
              color: iconConfig.color,
              height: iconConfig.height,
            );
    }
    return null;
  }
}
