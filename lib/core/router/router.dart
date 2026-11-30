import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import '../../features/workout/presentation/workout_sets/bloc/story_status/story_status_bloc.dart';
import '../shared_widgets/reusable_screens/no_connection_screen.dart';
import '../../features/calculator/presentation/screens/calcultor-steps/steps/height_screen.dart';
import '../../features/forma/presentation/forma/forma_programs_screen.dart';
import '../../features/saved-items/presentation/saved_and_downloads_screen.dart';
import 'package:injectable/injectable.dart';

import '../../features/auth/presentation/login/index.dart';
import '../../features/auth/presentation/login/screens/otp/otp_step_screen.dart';
import '../../features/auth/presentation/login/screens/phone/phone_step.dart';
import '../../features/auth/presentation/register/index.dart';
import '../../features/auth/presentation/register/success_screen.dart';
import '../../features/bottom-tabs/bottom_tabs.dart';
import '../../features/calculator/data/models/tdee_model.dart';
import '../../features/calculator/presentation/index.dart';
import '../../features/calculator/presentation/screens/calcultor-steps/calcultor_steps_screen.dart';
import '../../features/calculator/presentation/screens/calcultor-steps/steps/activity_level_screen.dart';
import '../../features/calculator/presentation/screens/calcultor-steps/steps/age_screen.dart';
import '../../features/calculator/presentation/screens/calcultor-steps/steps/goal_screen.dart';
import '../../features/calculator/presentation/screens/calcultor-steps/steps/weight_screen.dart';
import '../../features/calculator/presentation/screens/results/calcultor_results_screen.dart';
import '../../features/forma/data/models/program-model/program_model.dart';
import '../../features/forma/presentation/forma_quiz/index.dart';
import '../../features/forma/presentation/forma_quiz/screens/quiz_selection_screen.dart';
import '../../features/forma/presentation/forma_quiz/screens/recommended_program_screen.dart';
import '../../features/forma/presentation/workout-location/workout_location_screen.dart';
import '../../features/get_start/presentation/get_start_screen.dart';
import '../../features/intro/presentation/intro_screen.dart';
import '../../features/learn/data/models/module_model.dart';
import '../../features/learn/presentation/learn_screen.dart';
import '../../features/learn/presentation/screens/education-details/education_details_screen.dart';
import '../../features/learn/presentation/screens/education-videos-list-player/education_videos_list_player_screen.dart';
import '../../features/learn/presentation/screens/module-story/module_story_details_screen.dart';
import '../../features/profile/presentation/profile/profile_screen.dart';
import '../../features/profile/presentation/profile/update_profile_screen.dart';
import '../../features/program-day/presentation/program_day_screen.dart';
import '../../features/program-day/presentation/set_video_screen.dart';
import '../../features/program-details/presentation/preview-program/preview_program_screen.dart';
import '../../features/program-details/presentation/unsubscribe-program/program_details_screen.dart';
import '../../features/progress/add-photos-progress/presentation/add_photo_progress_screen.dart';
import '../../features/progress/add-photos-progress/presentation/how_to_take_photo_screen.dart';
import '../../features/progress/compare-progress/presentation/compare_progress_screen.dart';
import '../../features/progress/shared/index.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/video-player/video_player_screen.dart';
import '../../features/video-player/widgets/video_contoller_bar.dart';
import '../../features/workout/data/models/day-model/day_model.dart';
import '../../features/workout/presentation/finish_workout_screen.dart';
import '../../features/workout/presentation/workout-tap/workout_tap.dart';
import '../../features/workout/presentation/workout_counter/screens/workout_counter_screen.dart';
import '../../features/workout/presentation/workout_screen.dart';
import '../../features/workout/presentation/workout_sets/screens/workout_sets_screen.dart';

part 'router.gr.dart';

@singleton
@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          initial: true,
          page: SplashRoute.page,
        ),
        CustomRoute(
          page: IntroRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: GetStartRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: RegisterRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
            page: LoginRoute.page,
            transitionsBuilder: TransitionsBuilders.slideBottom,
            durationInMilliseconds: 400,
            children: [
              AutoRoute(page: PhoneStepRoute.page),
              AutoRoute(page: OtpStepRoute.page),
            ]),
        AutoRoute(page: NoConnectionRoute.page),
        CustomRoute(
          page: SuccessRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: CalcultorResultsRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: FormaQuizRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: QuizSelectionRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
            page: BottomTabsRoute.page,
            transitionsBuilder: TransitionsBuilders.slideBottom,
            durationInMilliseconds: 400,
            children: [
              AutoRoute(page: WorkoutRoute.page),
              AutoRoute(page: LearnRoute.page),
              AutoRoute(page: FormaProgramsRoute.page),
              AutoRoute(page: ProgressRoute.page),
              AutoRoute(page: CalcultorRoute.page),
              CustomRoute(
                page: ProfileRoute.page,
                transitionsBuilder: TransitionsBuilders.slideBottom,
                durationInMilliseconds: 400,
              ),
            ]),
        CustomRoute(
          page: CalcultorStepsRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
          children: [
            AutoRoute(page: AgeStepRoute.page),
            AutoRoute(page: WeightStepRoute.page),
            AutoRoute(page: HeightStepRoute.page),
            AutoRoute(page: ActivityLevelStepRoute.page),
            AutoRoute(page: GoalStepRoute.page),
          ],
        ),
        CustomRoute(
          page: RecommendedProgramRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: WorkoutLocationRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: UnSubscribeProgramDetailsRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: VideoPlayerRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: PreviewProgramRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: EducationDetailsRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: ModuleStoryDetailRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: EducationVideosListPlayerRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: ProgramDayRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: SetVideoRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: UpdateProfileRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: SavedAndDownloadsRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: AddPhotoProgressRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: HowToTakePhotoRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: CompareProgressRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: WorkoutCounterRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: WorkoutSetsRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
        CustomRoute(
          page: FinishWorkoutRoute.page,
          transitionsBuilder: TransitionsBuilders.slideBottom,
          durationInMilliseconds: 400,
        ),
      ];
}
