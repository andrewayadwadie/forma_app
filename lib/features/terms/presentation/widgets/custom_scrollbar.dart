import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_colors.dart';

class CustomScrollbar extends StatefulWidget {
  final ScrollController controller;

  const CustomScrollbar({super.key, required this.controller});

  @override
  State<CustomScrollbar> createState() => _CustomScrollbarState();
}

class _CustomScrollbarState extends State<CustomScrollbar> {
  final double _thumbHeight = 30.h; // Thumb height
  double _thumbPosition = 0.0;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_updateThumbPosition);
  }

  void _updateThumbPosition() {
    // Calculate the position of the scrollbar thumb
    if (widget.controller.hasClients) {
      double maxScrollExtent = widget.controller.position.maxScrollExtent;
      double viewportHeight = widget.controller.position.viewportDimension;

      if (maxScrollExtent > 0) {
        setState(() {
          _thumbPosition = widget.controller.offset /
              maxScrollExtent *
              (viewportHeight - _thumbHeight);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20.w,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            width: 3.0,
            color: Colors.grey[300], // Track color
          ),
          Positioned(
            child: Container(
              height: _thumbPosition + 20.w,
              width: 3.0,
              decoration: BoxDecoration(
                color: Color(0xff650744), // Thumb color
                borderRadius: BorderRadius.circular(4.0),
              ),
            ),
          ),
          Positioned(
            top: _thumbPosition + 5.w,
            child: Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: AppColors.primaryColor)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    widget.controller.removeListener(_updateThumbPosition);
    super.dispose();
  }
}
