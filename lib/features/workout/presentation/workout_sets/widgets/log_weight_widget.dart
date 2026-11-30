import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_story_presenter/flutter_story_presenter.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../../core/constants/app_icons.dart';
import '../../../../../core/enums/request_state.dart';
import '../../../../../core/enums/workout_set_state.dart';
import '../../../../../core/shared_widgets/app_button/app_button.dart';
import '../../../../../core/shared_widgets/app_button/icon_widget.dart';
import '../../../../../core/shared_widgets/app_toast.dart';
import '../../../../../core/shared_widgets/text/app_text.dart';
import '../../../../../core/shared_widgets/text/app_text_style_enum.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/translations.g.dart';
import '../../../../subscriptions/data/models/subscription-model/subscription_workout_completed.dart';
import '../../../data/models/exercise-model/exercise_model.dart';
import '../bloc/log_weight/log_weight_bloc.dart';
import 'overview_top_title_item_widget.dart';

class LogWeightWidget extends StatelessWidget {
  LogWeightWidget({
    super.key,
    required this.ctx,
    required this.exercise,
    required this.subscriptionWorkoutCompleted,
    required this.weekNumber,
    required this.dayNumber,
    required this.circuitIndex,
    required this.workoutIndex,
    required this.exerciseList,
    required this.storyController,
    required this.subscriptionId,
  });
  final String subscriptionId;
  final BuildContext ctx;

  final ExerciseModel exercise;

  final List<SubscriptionWorkoutCompleted> subscriptionWorkoutCompleted;
  final int weekNumber;
  final int dayNumber;
  final int circuitIndex;
  final int workoutIndex;
  final List<ExerciseModel> exerciseList;
  final _formKey = GlobalKey<FormState>();
  final FlutterStoryController? storyController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LogWeightBloc, LogWeightState>(
        listener: (context, state) {
      if (state.requestState == RequestState.error && state.errorMsg != null) {
        AppToast.showErrorToast(context, state.errorMsg!);
      } else if (state.requestState == RequestState.loaded &&
          state.progressResponse != null) {
        Navigator.pop(ctx);
      }
    }, builder: (context, state) {
      context.read<LogWeightBloc>().add(LogWeightEvent.started(
          subscriptionWorkoutCompleted,
          weekNumber,
          dayNumber,
          circuitIndex,
          workoutIndex,
          exerciseList.map((e) => e.sets.length).toList(),
          exerciseList.length,
          exerciseList));
      return AnimatedPadding(
        padding:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
            reverse: true,
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom),
            child: Container(
                width: MediaQuery.sizeOf(context).width,
                height: MediaQuery.sizeOf(context).height * 0.7,
                decoration: BoxDecoration(
                  color: AppColors.black,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(16.r)),
                ),
                child: Form(
                  key: _formKey,
                  child: Column(children: [
                    Gap(20.h),
                    //! title
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            title: LocaleKeys.log_weight,
                            style: AppTextStyle.poppinsWhiteW800F14,
                          ),
                          IconWidget(
                              iconConfig: IconConfig(
                                  onTap: () => Navigator.pop(ctx),
                                  name: AppIcons.cancelLogWeight,
                                  padding: EdgeInsets.all(8))),
                        ],
                      ),
                    ),
                    Gap(20.h),
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 20.w),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: AppColors.white, width: 1),
                        ),
                        child: Stack(
                          children: [
                            //! Top Title
                            PositionedDirectional(
                                top: 0,
                                start: 0,
                                end: 0,
                                child: Container(
                                    alignment: Alignment.center,
                                    height: 100.h,
                                    width: double.infinity,
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 16.w),
                                    child: OverviewTopTitleItem(
                                      isLogWieght: true,
                                      title: exercise.name ?? "",
                                      restTime: 0,
                                      setsCounts: exercise.sets,
                                      states: state.states,
                                      isExpanded: false,
                                    ))),

                            PositionedDirectional(
                              top: 110.h,
                              start: 0,
                              end: 0,
                              child: SizedBox(
                                height: 250.h,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    //! Exercise Description
                                    Expanded(
                                      flex: 3,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 17.w),
                                        child: SizedBox(
                                          width: double.infinity,
                                          child: AppText(
                                            title: exercise.description ?? "",
                                            style:
                                                AppTextStyle.interWhiteW400F14,
                                            isTranslated: false,
                                          )..modifyStyle(
                                              modifiedStyle: TextStyle(
                                                  color: AppColors.grey200)),
                                        ),
                                      ),
                                    ),
                                    //! Exercise Logs & History
                                    Expanded(
                                      flex: 9,
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                vertical: 5, horizontal: 12.w),
                                            child: Row(
                                              children: [
                                                Expanded(
                                                  flex: 2,
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    child: AppText(
                                                      title: LocaleKeys.set,
                                                      style: AppTextStyle
                                                          .interWhiteW400F14,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 5,
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    child: AppText(
                                                      title: LocaleKeys.rep,
                                                      style: AppTextStyle
                                                          .interWhiteW400F14,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 2,
                                                  child: Container(
                                                    alignment: Alignment.center,
                                                    child: AppText(
                                                      title: LocaleKeys.weight,
                                                      style: AppTextStyle
                                                          .interWhiteW400F14,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            child: ListView.builder(
                                              shrinkWrap: true,
                                              physics:
                                                  const BouncingScrollPhysics(),
                                              itemCount: state.weights.length,
                                              itemBuilder: (context, index) {
                                                return Container(
                                                  color: state.states[index] ==
                                                          WrokoutSetState.now
                                                      ? AppColors.grey
                                                          .withValues(
                                                              alpha: 0.3)
                                                      : null,
                                                  margin: EdgeInsets.symmetric(
                                                      vertical: 8),
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: Container(
                                                          alignment:
                                                              Alignment.center,
                                                          child: state.states[
                                                                      index] ==
                                                                  WrokoutSetState
                                                                      .done
                                                              ? CircleAvatar(
                                                                  radius: 12.r,
                                                                  backgroundColor:
                                                                      AppColors
                                                                          .white,
                                                                  child: Icon(
                                                                    Icons.check,
                                                                    color: AppColors
                                                                        .green500,
                                                                    size: 20.sp,
                                                                  ),
                                                                )
                                                              : AppText(
                                                                  title:
                                                                      "${index + 1}",
                                                                  style: AppTextStyle
                                                                      .interWhiteW400F17,
                                                                ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        flex: 2,
                                                        child: Container(
                                                          margin: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      30.w),
                                                          alignment:
                                                              Alignment.center,
                                                          height: 30.h,
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColors
                                                                .grey
                                                                .withValues(
                                                                    alpha: 0.3),
                                                            border: Border.all(
                                                                color: AppColors
                                                                    .white),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        32.r),
                                                          ),
                                                          child: AppText(
                                                            title:
                                                                "${exercise.sets[index]}",
                                                            style: AppTextStyle
                                                                .interWhiteW400F14,
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child: Container(
                                                          alignment:
                                                              Alignment.center,
                                                          margin: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      5.w),
                                                          height: 30.h,
                                                          child: TextFormField(
                                                            key:
                                                                ValueKey(index),
                                                            textAlign: TextAlign
                                                                .center,
                                                            keyboardType:
                                                                TextInputType
                                                                    .number,
                                                            initialValue: state
                                                                            .weights[
                                                                        index] !=
                                                                    0
                                                                ? "${state.weights[index]}"
                                                                : "",
                                                            style: GoogleFonts
                                                                .inter(
                                                              color: AppColors
                                                                  .white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              fontSize: 14.sp,
                                                            ),
                                                            decoration:
                                                                InputDecoration(
                                                              isDense: true,
                                                              hintText: "--",
                                                              hintStyle:
                                                                  GoogleFonts
                                                                      .inter(
                                                                color: AppColors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                fontSize: 14.sp,
                                                              ),
                                                              contentPadding:
                                                                  EdgeInsets.symmetric(
                                                                      vertical:
                                                                          8,
                                                                      horizontal:
                                                                          8),
                                                              enabledBorder:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            32.r),
                                                                borderSide: BorderSide(
                                                                    color: AppColors
                                                                        .white),
                                                              ),
                                                              focusedBorder:
                                                                  OutlineInputBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            32.r),
                                                                borderSide: BorderSide(
                                                                    color: AppColors
                                                                        .white),
                                                              ),
                                                              filled: true,
                                                              fillColor: AppColors
                                                                  .grey
                                                                  .withValues(
                                                                      alpha:
                                                                          0.3),
                                                            ),
                                                            onChanged: (value) {
                                                              if (value
                                                                  .isNotEmpty) {
                                                                final weight =
                                                                    int.tryParse(
                                                                            value) ??
                                                                        0;
                                                                context
                                                                    .read<
                                                                        LogWeightBloc>()
                                                                    .add(LogWeightEvent
                                                                        .updateWeight(
                                                                            index,
                                                                            weight));
                                                              }
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                      Gap(12.w),
                                                    ],
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            //! Switch Exercise
                            PositionedDirectional(
                              top: 380.h,
                              start: 100.w,
                              end: 100.w,
                              child: GestureDetector(
                                onTap: () async {
                                  /*
                                    await showModalBottomSheet(
                                        context: context,
                                        // enableDrag: true,
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        builder: (ctx) {
                                          return SwitchWorkoutWidget(
                                            stories: stories,
                                            ctx: ctx,
                                            storyController: storyController,
                                            circuitStates: circuitStates,
                                            states: states,
                                            exerciseList: exerciseList,
                                            exercise: exercise,
                                            weights: weights,
                                            subscriptionWorkoutCompleted:
                                                subscriptionWorkoutCompleted,
                                            weekNumber: weekNumber,
                                            dayNumber: dayNumber,
                                            circuitIndex: circuitIndex,
                                            workoutIndex: workoutIndex,
                                          );
                                        });

                                        */
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  margin: EdgeInsets.only(bottom: 10.h),
                                  height: 30.h,
                                  decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius:
                                          BorderRadius.circular(20.r)),
                                  child: AppText(
                                      title: "Switch Exercise",
                                      isTranslated: false,
                                      style: AppTextStyle.poppinsBlackW400F14),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    //! Log Weight
                    GestureDetector(
                      onTap: state.isButtonActive
                          ? () {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                context.read<LogWeightBloc>().add(
                                    LogWeightEvent.submitWeights(
                                        weekNumber,
                                        dayNumber,
                                        circuitIndex,
                                        workoutIndex,
                                        subscriptionId));
                              }
                            }
                          : null,
                      child: state.requestState == RequestState.loading
                          ? CircularProgressIndicator(
                              color: AppColors.white,
                            )
                          : Container(
                              alignment: Alignment.center,
                              margin: EdgeInsets.only(
                                  bottom: 20.h,
                                  top: 28.h,
                                  left: 20.w,
                                  right: 20.w),
                              height: 40.h,
                              decoration: BoxDecoration(
                                  color: state.isButtonActive
                                      ? AppColors.primaryColor
                                      : AppColors.primary50,
                                  borderRadius: BorderRadius.circular(50.r)),
                              child: AppText(
                                  title: LocaleKeys.log_weight,
                                  style: AppTextStyle.interBlackW700F16)
                                ..modifyStyle(
                                    modifiedStyle: TextStyle(
                                        color: state.isButtonActive
                                            ? AppColors.white
                                            : AppColors.buttonPrimaryColor)),
                            ),
                    )
                  ]),
                ))),
      );
    });
  }
}
