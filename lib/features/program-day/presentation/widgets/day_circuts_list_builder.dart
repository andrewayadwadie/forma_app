import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_icons.dart';
import '../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../core/shared_widgets/app_button/icon_widget.dart';
import 'set_card_builder.dart';
import 'package:gap/gap.dart';

import '../../../../core/shared_widgets/text/app_text.dart';
import '../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../generated/translations.g.dart';
import '../../../workout/data/models/circuit-model/circuit_model.dart';

class DayCircutsListBuilder extends StatelessWidget {
  const DayCircutsListBuilder({super.key, required this.circuits});
  final List<CircuitModel> circuits;
  bool isPartOfSuperSet(int index) {
    return !circuits[index]
        .isNormalSet; // Example logic for determining if it's a superset
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: circuits.length,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, circuitIndex) {
        CircuitModel circuitModel = circuits[circuitIndex];
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Main Container with Custom Border
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    title: "${circuitModel.name}",
                    style: AppTextStyle.interWhiteW700F18,
                  ),
                  Gap(10.h),
                  Visibility(
                      visible: !isPartOfSuperSet(circuitIndex),
                      child: SetsListBuilder(circuitModel: circuitModel)),
                  Visibility(
                    visible: isPartOfSuperSet(circuitIndex),
                    child: CustomPaint(
                        painter: CircuitBorderPainter(
                          borderRadius: 16.r,
                          hasGap: isPartOfSuperSet(circuitIndex),
                          gapWidth: 120.w, // Adjust as needed
                          gapPosition: MediaQuery.sizeOf(context).width / 2 -
                              70.w, // Align with the label
                        ),
                        child: SetsListBuilder(circuitModel: circuitModel)),
                  ),
                ],
              ),

              // Superset Label
              if (isPartOfSuperSet(circuitIndex))
                PositionedDirectional(
                  top: 20.h,
                  start: MediaQuery.sizeOf(context).width / 2 - 70.w,
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Color(0xffFE12AC).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    width: 120.w,
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          tr(LocaleKeys.superset),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Gap(5.w),
                        IconWidget(
                          iconConfig: IconConfig(
                            name: AppIcons.infoIcon,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class SetsListBuilder extends StatelessWidget {
  const SetsListBuilder({super.key, required this.circuitModel});

  final CircuitModel circuitModel;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemCount: circuitModel.exerciseList.length,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, setIndex) {
        return SetCardBuilder(
            exercise: circuitModel.exerciseList[setIndex],
            isPartOfSuperSet: !circuitModel.isNormalSet);
      },
    );
  }
}

class CircuitBorderPainter extends CustomPainter {
  final bool hasGap;
  final double gapWidth;
  final double gapPosition;
  final double borderRadius;

  CircuitBorderPainter({
    required this.hasGap,
    this.gapWidth = 80.0,
    this.gapPosition = 100.0,
    this.borderRadius = 8.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xffA1A5AB)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final path = Path();

    // Top-left corner
    path.moveTo(borderRadius, 0);

    // Top border with gap
    if (hasGap) {
      path.lineTo(gapPosition, 0); // Draw up to the start of the gap
      path.moveTo(gapPosition + gapWidth, 0); // Skip the gap
    }
    path.lineTo(size.width - borderRadius, 0); // End of top border

    // Top-right corner
    path.arcToPoint(
      Offset(size.width, borderRadius),
      radius: Radius.circular(borderRadius),
      clockwise: true,
    );

    // Right border
    path.lineTo(size.width, size.height - borderRadius);

    // Bottom-right corner
    path.arcToPoint(
      Offset(size.width - borderRadius, size.height),
      radius: Radius.circular(borderRadius),
      clockwise: true,
    );

    // Bottom border
    path.lineTo(borderRadius, size.height);

    // Bottom-left corner
    path.arcToPoint(
      Offset(0, size.height - borderRadius),
      radius: Radius.circular(borderRadius),
      clockwise: true,
    );

    // Left border
    path.lineTo(0, borderRadius);

    // Top-left corner
    path.arcToPoint(
      Offset(borderRadius, 0),
      radius: Radius.circular(borderRadius),
      clockwise: true,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
