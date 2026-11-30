import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/models/terms_model.dart';
import 'custom_scrollbar.dart';

import '../../../../generated/translations.g.dart';

class ScrollableText extends StatefulWidget {
  const ScrollableText({super.key, required this.terms});
  final TermsModel terms;

  @override
  State<ScrollableText> createState() => _ScrollableTextState();
}

class _ScrollableTextState extends State<ScrollableText> {
  final ScrollController _scrollController = ScrollController();

  String get termsAndConditionsText {
    String text = '';

    if (widget.terms.privacyPolicy?.trim().isNotEmpty ?? false) {
      text = '${tr(LocaleKeys.privacy_policy)}\n${widget.terms.privacyPolicy!}';
    }
    if (widget.terms.termsAndConditions?.trim().isNotEmpty ?? false) {
      text =
          "$text\n${tr(LocaleKeys.terms_conditions)}\n${widget.terms.termsAndConditions!}";
    }
    return text;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      child: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            padding: EdgeInsets.zero,
            child: Container(
              width: MediaQuery.sizeOf(context).width,
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: Text(
                termsAndConditionsText,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
          Positioned(
            right: 8.0,
            top: 0,
            bottom: 0,
            child: CustomScrollbar(
              controller: _scrollController,
            ),
          ),
        ],
      ),
    );
  }
}
