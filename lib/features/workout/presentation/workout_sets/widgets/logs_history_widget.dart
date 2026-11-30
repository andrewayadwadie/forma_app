import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../core/enums/request_state.dart';
import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/shared_widgets/app_toast.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import '../bloc/overview/overview_bloc.dart';

class LogsHistoryWidget extends StatefulWidget {
  const LogsHistoryWidget({
    super.key,
    required this.description,
    required this.setsCounts,
    required this.states,
    required this.weights,
    required this.circuitIndex,
    required this.exerciseIndex,
    required this.weekNumber,
    required this.dayNumber,
    required this.subscriptionId,
  });

  final String description;
  final List<int> setsCounts;
  final List<WrokoutSetState> states;
  final List<int> weights;
  final int circuitIndex;
  final int exerciseIndex;
  final int weekNumber;
  final int dayNumber;
  final String subscriptionId;

  @override
  State<LogsHistoryWidget> createState() => _LogsHistoryWidgetState();
}

class _LogsHistoryWidgetState extends State<LogsHistoryWidget> {
  final _formKey = GlobalKey<FormState>();
  late List<TextEditingController> _weightControllers;
  late List<WrokoutSetState> _states;
  late List<int> _weights;
  // Add this flag to track if user is currently editing
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    // Create a local copy of the states and weights
    _states = List<WrokoutSetState>.from(widget.states);
    _weights = List<int>.from(widget.weights);
    _initControllers();
  }

  @override
  void didUpdateWidget(LogsHistoryWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Only update controllers if not currently editing
    if (!_isEditing) {
      // Check if the widget's props have changed and update local copies
      if (oldWidget.weights != widget.weights) {
        _weights = List<int>.from(widget.weights);
        _initControllers();
      }

      if (oldWidget.states != widget.states) {
        _states = List<WrokoutSetState>.from(widget.states);
      }
    }
  }

  void _initControllers() {
    // Always ensure _weights has enough elements
    if (_weights.length < widget.setsCounts.length) {
      _weights = List.generate(
        widget.setsCounts.length,
        (index) => index < _weights.length ? _weights[index] : 0,
      );
    }

    // Initialize controllers with the weights
    _weightControllers = List.generate(_weights.length, (index) {
      return TextEditingController(
        text: _weights[index] == 0 ? "--" : "${_weights[index]}",
      );
    });
  }

  @override
  void dispose() {
    for (var controller in _weightControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  // Modified to handle focus changes
  void _submitWeight(
    int index,
    String value,
  ) {
    if (index >= _weights.length) return;

    int weight = 0;
    if (value != "--" && value.isNotEmpty) {
      weight = int.tryParse(value) ?? 0;
    }

    // Update local state
    setState(() {
      _weights[index] = weight;
    });
  }

  // Add this new method to submit to the Bloc when editing is complete
  void _finalizeWeight(int index, int setNumber, int reps) {
    if (index >= _weights.length) return;

    int weight = _weights[index];

    // Update state by index
    context.read<OverviewBloc>().add(
          OverviewEvent.updateStateByIndex(
            circuitIndex: widget.circuitIndex,
            exerciseIndex: widget.exerciseIndex,
            index: index,
            weight: weight,
          ),
        );

    // Submit weights to API
    context.read<OverviewBloc>().add(
          OverviewEvent.submitWeights(
            widget.weekNumber,
            widget.dayNumber,
            widget.circuitIndex,
            widget.exerciseIndex,
            widget.subscriptionId,
            reps,
            weight,
            setNumber,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    // Always ensure _states has enough elements
    if (_states.length < widget.setsCounts.length) {
      _states = List.generate(
        widget.setsCounts.length,
        (index) =>
            index < _states.length ? _states[index] : WrokoutSetState.pending,
      );
    }

    return PositionedDirectional(
      top: 0,
      start: 0,
      end: 0,
      child: SizedBox(
        height: 350.h, // Increased height to accommodate the button
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //! Exercise Description
            Expanded(
              flex: 2,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: SizedBox(
                  width: double.infinity,
                  child: AppText(
                    title: widget.description,
                    style: AppTextStyle.interWhiteW400F14,
                    isTranslated: false,
                  )..modifyStyle(
                      modifiedStyle: TextStyle(color: AppColors.grey200)),
                ),
              ),
            ),
            //! Exercise Logs & History
            Expanded(
              flex: 6,
              child: Column(
                children: [
                  Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 5, horizontal: 12.w),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Container(
                            alignment: Alignment.center,
                            child: AppText(
                              title: LocaleKeys.set,
                              style: AppTextStyle.interWhiteW400F14,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: Container(
                            alignment: Alignment.center,
                            child: AppText(
                              title: LocaleKeys.rep,
                              style: AppTextStyle.interWhiteW400F14,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Container(
                            alignment: Alignment.center,
                            child: AppText(
                              title: LocaleKeys.weight,
                              style: AppTextStyle.interWhiteW400F14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Form(
                      key: _formKey,
                      child: SingleChildScrollView(
                        physics: ClampingScrollPhysics(),
                        child: ListView.builder(
                          physics:
                              NeverScrollableScrollPhysics(), // Disable ListView scrolling
                          shrinkWrap: true,
                          itemCount: widget.setsCounts.length,
                          itemBuilder: (context, index) {
                            // Safely get the current state using local copy
                            final currentState = _states.length > index
                                ? _states[index]
                                : WrokoutSetState.pending;

                            return Container(
                              color: currentState == WrokoutSetState.now
                                  ? AppColors.grey.withValues(alpha: 0.3)
                                  : null,
                              margin: EdgeInsets.symmetric(vertical: 5),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      child: (_states.length > index &&
                                              _states[index] ==
                                                  WrokoutSetState.done)
                                          ? CircleAvatar(
                                              radius: 12.r,
                                              backgroundColor: AppColors.white,
                                              child: Icon(
                                                Icons.check,
                                                color: AppColors.green500,
                                                size: 20.sp,
                                              ),
                                            )
                                          : Center(
                                              child: AppText(
                                                title: "${index + 1}",
                                                style: AppTextStyle
                                                    .interWhiteW400F17,
                                                isTranslated: false,
                                              ),
                                            ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Container(
                                      margin: EdgeInsets.symmetric(
                                          horizontal: 30.w),
                                      alignment: Alignment.center,
                                      height: 30.h,
                                      decoration: BoxDecoration(
                                        color: AppColors.grey
                                            .withValues(alpha: 0.3),
                                        border:
                                            Border.all(color: AppColors.white),
                                        borderRadius:
                                            BorderRadius.circular(32.r),
                                      ),
                                      child: AppText(
                                        title: "${widget.setsCounts[index]}",
                                        style: AppTextStyle.interWhiteW400F14,
                                        isTranslated: false,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: BlocConsumer<OverviewBloc,
                                        OverviewState>(
                                      listenWhen: (previous, current) =>
                                          previous.requestState !=
                                              current.requestState &&
                                          current.requestState ==
                                              RequestState.loaded,
                                      listener: (context, state) {
                                        if (state.requestState ==
                                                RequestState.error &&
                                            state.errorMsg != null) {
                                          AppToast.showErrorToast(
                                              context, state.errorMsg!);
                                        }
                                      },
                                      builder: (context, state) {
                                        return Container(
                                          alignment: Alignment.center,
                                          margin: EdgeInsets.symmetric(
                                              horizontal: 5.w),
                                          height: 30.h,
                                          decoration: BoxDecoration(
                                            color: AppColors.grey
                                                .withValues(alpha: 0.3),
                                            border: Border.all(
                                                color: AppColors.white),
                                            borderRadius:
                                                BorderRadius.circular(32.r),
                                          ),
                                          child: Builder(builder: (context) {
                                            // Ensure controllers are available
                                            if (index >=
                                                _weightControllers.length) {
                                              _initControllers();
                                            }

                                            return Focus(
                                              onFocusChange: (hasFocus) {
                                                // Set editing flag when focused
                                                setState(() {
                                                  _isEditing = hasFocus;
                                                });

                                                // Submit the value when losing focus
                                                if (!hasFocus) {
                                                  _finalizeWeight(
                                                      index,
                                                      index + 1,
                                                      widget.setsCounts[index]);
                                                }
                                              },
                                              child: TextFormField(
                                                controller: index <
                                                        _weightControllers
                                                            .length
                                                    ? _weightControllers[index]
                                                    : TextEditingController(
                                                        text: ""),
                                                textAlign: TextAlign.center,
                                                keyboardType:
                                                    TextInputType.number,
                                                style: GoogleFonts.inter(
                                                  color: AppColors.white,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 14.sp,
                                                ),

                                                decoration: InputDecoration(
                                                  isDense: true,
                                                  hintText: "--",
                                                  hintStyle: GoogleFonts.inter(
                                                    color: AppColors.white,
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 14.sp,
                                                  ),
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                          vertical: 8,
                                                          horizontal: 8),
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            32.r),
                                                    borderSide: BorderSide(
                                                        color: AppColors.white),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            32.r),
                                                    borderSide: BorderSide(
                                                        color: AppColors.white),
                                                  ),
                                                  filled: true,
                                                  fillColor: AppColors.grey
                                                      .withValues(alpha: 0.3),
                                                ),

                                                // Only update local state while typing
                                                onChanged: (value) {
                                                  _submitWeight(index, value);
                                                },
                                              ),
                                            );
                                          }),
                                        );
                                      },
                                    ),
                                  ),
                                  Gap(12.w),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // // Add the submit button
            // BlocBuilder<OverviewBloc, OverviewState>(
            //   builder: (context, state) {
            //     return Container(
            //       margin: EdgeInsets.only(
            //         bottom: 60.h,
            //       ),
            //       child: Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //         children: [
            //           state.requestState == RequestState.loading
            //               ? CircularProgressIndicator(
            //                   color: AppColors.white,
            //                 )
            //               : GestureDetector(
            //                   onTap: state.isButtonActive
            //                       ? () {
            //                           // Reset editing state
            //                           setState(() {
            //                             _isEditing = false;
            //                           });

            //                           // Update all weights before submitting
            //                           for (int i = 0;
            //                               i < _weightControllers.length;
            //                               i++) {
            //                             int weight = 0;
            //                             String value =
            //                                 _weightControllers[i].text;
            //                             if (value != "--" && value.isNotEmpty) {
            //                               weight = int.tryParse(value) ?? 0;
            //                             }

            //                             // Update local state
            //                             setState(() {
            //                               if (i < _weights.length) {
            //                                 _weights[i] = weight;
            //                               }
            //                             });

            //                             context.read<OverviewBloc>().add(
            //                                   OverviewEvent.updateStateByIndex(
            //                                     circuitIndex:
            //                                         widget.circuitIndex,
            //                                     exerciseIndex:
            //                                         widget.exerciseIndex,
            //                                     index: i,
            //                                     weight: weight,
            //                                   ),
            //                                 );
            //                           }

            //                           // Submit all weights
            //                           context.read<OverviewBloc>().add(
            //                                 OverviewEvent.submitWeights(
            //                                   widget.weekNumber,
            //                                   widget.dayNumber,
            //                                   widget.circuitIndex,
            //                                   widget.exerciseIndex,
            //                                   widget.subscriptionId,
            //                                 ),
            //                               );
            //                         }
            //                       : null,
            //                   child: Container(
            //                     alignment: Alignment.center,
            //                     width: 125.w,
            //                     height: 30.h,
            //                     decoration: BoxDecoration(
            //                         color: state.isButtonActive
            //                             ? AppColors.primaryColor
            //                             : AppColors.primary50,
            //                         borderRadius: BorderRadius.circular(50.r)),
            //                     child: AppText(
            //                         title: LocaleKeys.log_weight,
            //                         style: AppTextStyle.interBlackW700F14)
            //                       ..modifyStyle(
            //                           modifiedStyle: TextStyle(
            //                               color: state.isButtonActive
            //                                   ? AppColors.white
            //                                   : AppColors.buttonPrimaryColor)),
            //                   ),
            //                 ),
            //           GestureDetector(
            //             onTap: () {},
            //             child: Container(
            //               alignment: Alignment.center,
            //               width: 125.w,
            //               height: 30.h,
            //               decoration: BoxDecoration(
            //                   color: AppColors.white,
            //                   borderRadius: BorderRadius.circular(20.r)),
            //               child: AppText(
            //                   title: LocaleKeys.switch_exercise,
            //                   style: AppTextStyle.poppinsBlackW400F14),
            //             ),
            //           ),
            //         ],
            //       ),
            //     );
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}
