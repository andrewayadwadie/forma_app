import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/shared_widgets/loading_widget.dart';
import 'last_update_builder.dart';
import 'scrollable_text.dart';
import 'terms_header_builder.dart';
import '../../../../generated/translations.g.dart';
import 'package:gap/gap.dart';

import '../../../../core/enums/request_state.dart';
import '../../../../core/shared_widgets/sheets/base_app_sheet.dart';
import '../bloc/terms_bloc.dart';

showAppTermsAndConditions(BuildContext context) {
  showBaseAppSheet(
    AppSheetModel(
        context: context,
        height: MediaQuery.of(context).size.height * 0.9,
        title: LocaleKeys.terms_conditions_pp,
        onCancel: () {},
        child: BlocBuilder<TermsBloc, TermsState>(
          builder: (context, state) {
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: state.requestState == RequestState.loading
                  ? LoadingWidget()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TermsHeaderBuilder(),
                        Gap(10.h),
                        LastUpdateBuilder(),
                        Gap(10.h),
                        if (state.terms != null)
                          ScrollableText(terms: state.terms!),
                      ],
                    ),
            );
          },
        )),
  );
}
