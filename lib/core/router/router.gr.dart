// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

/// generated route for
/// [ActivityLevelStepScreen]
class ActivityLevelStepRoute extends PageRouteInfo<void> {
  const ActivityLevelStepRoute({List<PageRouteInfo>? children})
      : super(
          ActivityLevelStepRoute.name,
          initialChildren: children,
        );

  static const String name = 'ActivityLevelStepRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ActivityLevelStepScreen();
    },
  );
}

/// generated route for
/// [AddPhotoProgressScreen]
class AddPhotoProgressRoute extends PageRouteInfo<void> {
  const AddPhotoProgressRoute({List<PageRouteInfo>? children})
      : super(
          AddPhotoProgressRoute.name,
          initialChildren: children,
        );

  static const String name = 'AddPhotoProgressRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddPhotoProgressScreen();
    },
  );
}

/// generated route for
/// [AgeStepScreen]
class AgeStepRoute extends PageRouteInfo<void> {
  const AgeStepRoute({List<PageRouteInfo>? children})
      : super(
          AgeStepRoute.name,
          initialChildren: children,
        );

  static const String name = 'AgeStepRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AgeStepScreen();
    },
  );
}

/// generated route for
/// [BottomTabsScreen]
class BottomTabsRoute extends PageRouteInfo<void> {
  const BottomTabsRoute({List<PageRouteInfo>? children})
      : super(
          BottomTabsRoute.name,
          initialChildren: children,
        );

  static const String name = 'BottomTabsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BottomTabsScreen();
    },
  );
}

/// generated route for
/// [CalcultorResultsScreen]
class CalcultorResultsRoute extends PageRouteInfo<CalcultorResultsRouteArgs> {
  CalcultorResultsRoute({
    Key? key,
    required TdeeModel tdeeModel,
    List<PageRouteInfo>? children,
  }) : super(
          CalcultorResultsRoute.name,
          args: CalcultorResultsRouteArgs(
            key: key,
            tdeeModel: tdeeModel,
          ),
          initialChildren: children,
        );

  static const String name = 'CalcultorResultsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<CalcultorResultsRouteArgs>();
      return CalcultorResultsScreen(
        key: args.key,
        tdeeModel: args.tdeeModel,
      );
    },
  );
}

class CalcultorResultsRouteArgs {
  const CalcultorResultsRouteArgs({
    this.key,
    required this.tdeeModel,
  });

  final Key? key;

  final TdeeModel tdeeModel;

  @override
  String toString() {
    return 'CalcultorResultsRouteArgs{key: $key, tdeeModel: $tdeeModel}';
  }
}

/// generated route for
/// [CalcultorScreen]
class CalcultorRoute extends PageRouteInfo<void> {
  const CalcultorRoute({List<PageRouteInfo>? children})
      : super(
          CalcultorRoute.name,
          initialChildren: children,
        );

  static const String name = 'CalcultorRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CalcultorScreen();
    },
  );
}

/// generated route for
/// [CalcultorStepsScreen]
class CalcultorStepsRoute extends PageRouteInfo<void> {
  const CalcultorStepsRoute({List<PageRouteInfo>? children})
      : super(
          CalcultorStepsRoute.name,
          initialChildren: children,
        );

  static const String name = 'CalcultorStepsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CalcultorStepsScreen();
    },
  );
}

/// generated route for
/// [CompareProgressScreen]
class CompareProgressRoute extends PageRouteInfo<void> {
  const CompareProgressRoute({List<PageRouteInfo>? children})
      : super(
          CompareProgressRoute.name,
          initialChildren: children,
        );

  static const String name = 'CompareProgressRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CompareProgressScreen();
    },
  );
}

/// generated route for
/// [EducationDetailsScreen]
class EducationDetailsRoute extends PageRouteInfo<EducationDetailsRouteArgs> {
  EducationDetailsRoute({
    Key? key,
    required bool fullAccess,
    List<PageRouteInfo>? children,
  }) : super(
          EducationDetailsRoute.name,
          args: EducationDetailsRouteArgs(
            key: key,
            fullAccess: fullAccess,
          ),
          initialChildren: children,
        );

  static const String name = 'EducationDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EducationDetailsRouteArgs>();
      return EducationDetailsScreen(
        key: args.key,
        fullAccess: args.fullAccess,
      );
    },
  );
}

class EducationDetailsRouteArgs {
  const EducationDetailsRouteArgs({
    this.key,
    required this.fullAccess,
  });

  final Key? key;

  final bool fullAccess;

  @override
  String toString() {
    return 'EducationDetailsRouteArgs{key: $key, fullAccess: $fullAccess}';
  }
}

/// generated route for
/// [EducationVideosListPlayerScreen]
class EducationVideosListPlayerRoute
    extends PageRouteInfo<EducationVideosListPlayerRouteArgs> {
  EducationVideosListPlayerRoute({
    Key? key,
    required ModuleVideoModel module,
    List<PageRouteInfo>? children,
  }) : super(
          EducationVideosListPlayerRoute.name,
          args: EducationVideosListPlayerRouteArgs(
            key: key,
            module: module,
          ),
          initialChildren: children,
        );

  static const String name = 'EducationVideosListPlayerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EducationVideosListPlayerRouteArgs>();
      return EducationVideosListPlayerScreen(
        key: args.key,
        module: args.module,
      );
    },
  );
}

class EducationVideosListPlayerRouteArgs {
  const EducationVideosListPlayerRouteArgs({
    this.key,
    required this.module,
  });

  final Key? key;

  final ModuleVideoModel module;

  @override
  String toString() {
    return 'EducationVideosListPlayerRouteArgs{key: $key, module: $module}';
  }
}

/// generated route for
/// [FinishWorkoutScreen]
class FinishWorkoutRoute extends PageRouteInfo<FinishWorkoutRouteArgs> {
  FinishWorkoutRoute({
    Key? key,
    required String weekNumber,
    required String dayNumber,
    required String programName,
    required DayModel day,
    required StoryStatusBloc storyStatusBloc,
    List<PageRouteInfo>? children,
  }) : super(
          FinishWorkoutRoute.name,
          args: FinishWorkoutRouteArgs(
            key: key,
            weekNumber: weekNumber,
            dayNumber: dayNumber,
            programName: programName,
            day: day,
            storyStatusBloc: storyStatusBloc,
          ),
          initialChildren: children,
        );

  static const String name = 'FinishWorkoutRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<FinishWorkoutRouteArgs>();
      return FinishWorkoutScreen(
        key: args.key,
        weekNumber: args.weekNumber,
        dayNumber: args.dayNumber,
        programName: args.programName,
        day: args.day,
        storyStatusBloc: args.storyStatusBloc,
      );
    },
  );
}

class FinishWorkoutRouteArgs {
  const FinishWorkoutRouteArgs({
    this.key,
    required this.weekNumber,
    required this.dayNumber,
    required this.programName,
    required this.day,
    required this.storyStatusBloc,
  });

  final Key? key;

  final String weekNumber;

  final String dayNumber;

  final String programName;

  final DayModel day;

  final StoryStatusBloc storyStatusBloc;

  @override
  String toString() {
    return 'FinishWorkoutRouteArgs{key: $key, weekNumber: $weekNumber, dayNumber: $dayNumber, programName: $programName, day: $day, storyStatusBloc: $storyStatusBloc}';
  }
}

/// generated route for
/// [FormaProgramsScreen]
class FormaProgramsRoute extends PageRouteInfo<void> {
  const FormaProgramsRoute({List<PageRouteInfo>? children})
      : super(
          FormaProgramsRoute.name,
          initialChildren: children,
        );

  static const String name = 'FormaProgramsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FormaProgramsScreen();
    },
  );
}

/// generated route for
/// [FormaQuizScreen]
class FormaQuizRoute extends PageRouteInfo<void> {
  const FormaQuizRoute({List<PageRouteInfo>? children})
      : super(
          FormaQuizRoute.name,
          initialChildren: children,
        );

  static const String name = 'FormaQuizRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FormaQuizScreen();
    },
  );
}

/// generated route for
/// [GetStartScreen]
class GetStartRoute extends PageRouteInfo<void> {
  const GetStartRoute({List<PageRouteInfo>? children})
      : super(
          GetStartRoute.name,
          initialChildren: children,
        );

  static const String name = 'GetStartRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const GetStartScreen();
    },
  );
}

/// generated route for
/// [GoalStepScreen]
class GoalStepRoute extends PageRouteInfo<void> {
  const GoalStepRoute({List<PageRouteInfo>? children})
      : super(
          GoalStepRoute.name,
          initialChildren: children,
        );

  static const String name = 'GoalStepRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const GoalStepScreen();
    },
  );
}

/// generated route for
/// [HeightStepScreen]
class HeightStepRoute extends PageRouteInfo<void> {
  const HeightStepRoute({List<PageRouteInfo>? children})
      : super(
          HeightStepRoute.name,
          initialChildren: children,
        );

  static const String name = 'HeightStepRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HeightStepScreen();
    },
  );
}

/// generated route for
/// [HowToTakePhotoScreen]
class HowToTakePhotoRoute extends PageRouteInfo<void> {
  const HowToTakePhotoRoute({List<PageRouteInfo>? children})
      : super(
          HowToTakePhotoRoute.name,
          initialChildren: children,
        );

  static const String name = 'HowToTakePhotoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HowToTakePhotoScreen();
    },
  );
}

/// generated route for
/// [IntroScreen]
class IntroRoute extends PageRouteInfo<void> {
  const IntroRoute({List<PageRouteInfo>? children})
      : super(
          IntroRoute.name,
          initialChildren: children,
        );

  static const String name = 'IntroRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const IntroScreen();
    },
  );
}

/// generated route for
/// [LearnScreen]
class LearnRoute extends PageRouteInfo<void> {
  const LearnRoute({List<PageRouteInfo>? children})
      : super(
          LearnRoute.name,
          initialChildren: children,
        );

  static const String name = 'LearnRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LearnScreen();
    },
  );
}

/// generated route for
/// [LoginScreen]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
      : super(
          LoginRoute.name,
          initialChildren: children,
        );

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginScreen();
    },
  );
}

/// generated route for
/// [ModuleStoryDetailScreen]
class ModuleStoryDetailRoute extends PageRouteInfo<ModuleStoryDetailRouteArgs> {
  ModuleStoryDetailRoute({
    Key? key,
    required ModuleStoryModel story,
    List<PageRouteInfo>? children,
  }) : super(
          ModuleStoryDetailRoute.name,
          args: ModuleStoryDetailRouteArgs(
            key: key,
            story: story,
          ),
          initialChildren: children,
        );

  static const String name = 'ModuleStoryDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ModuleStoryDetailRouteArgs>();
      return ModuleStoryDetailScreen(
        key: args.key,
        story: args.story,
      );
    },
  );
}

class ModuleStoryDetailRouteArgs {
  const ModuleStoryDetailRouteArgs({
    this.key,
    required this.story,
  });

  final Key? key;

  final ModuleStoryModel story;

  @override
  String toString() {
    return 'ModuleStoryDetailRouteArgs{key: $key, story: $story}';
  }
}

/// generated route for
/// [NoConnectionScreen]
class NoConnectionRoute extends PageRouteInfo<void> {
  const NoConnectionRoute({List<PageRouteInfo>? children})
      : super(
          NoConnectionRoute.name,
          initialChildren: children,
        );

  static const String name = 'NoConnectionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const NoConnectionScreen();
    },
  );
}

/// generated route for
/// [OtpStepScreen]
class OtpStepRoute extends PageRouteInfo<void> {
  const OtpStepRoute({List<PageRouteInfo>? children})
      : super(
          OtpStepRoute.name,
          initialChildren: children,
        );

  static const String name = 'OtpStepRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OtpStepScreen();
    },
  );
}

/// generated route for
/// [PhoneStepScreen]
class PhoneStepRoute extends PageRouteInfo<void> {
  const PhoneStepRoute({List<PageRouteInfo>? children})
      : super(
          PhoneStepRoute.name,
          initialChildren: children,
        );

  static const String name = 'PhoneStepRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PhoneStepScreen();
    },
  );
}

/// generated route for
/// [PreviewProgramScreen]
class PreviewProgramRoute extends PageRouteInfo<PreviewProgramRouteArgs> {
  PreviewProgramRoute({
    Key? key,
    required String id,
    required bool gym,
    List<PageRouteInfo>? children,
  }) : super(
          PreviewProgramRoute.name,
          args: PreviewProgramRouteArgs(
            key: key,
            id: id,
            gym: gym,
          ),
          initialChildren: children,
        );

  static const String name = 'PreviewProgramRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PreviewProgramRouteArgs>();
      return PreviewProgramScreen(
        key: args.key,
        id: args.id,
        gym: args.gym,
      );
    },
  );
}

class PreviewProgramRouteArgs {
  const PreviewProgramRouteArgs({
    this.key,
    required this.id,
    required this.gym,
  });

  final Key? key;

  final String id;

  final bool gym;

  @override
  String toString() {
    return 'PreviewProgramRouteArgs{key: $key, id: $id, gym: $gym}';
  }
}

/// generated route for
/// [ProfileScreen]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
      : super(
          ProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfileScreen();
    },
  );
}

/// generated route for
/// [ProgramDayScreen]
class ProgramDayRoute extends PageRouteInfo<ProgramDayRouteArgs> {
  ProgramDayRoute({
    Key? key,
    required DayModel day,
    List<PageRouteInfo>? children,
  }) : super(
          ProgramDayRoute.name,
          args: ProgramDayRouteArgs(
            key: key,
            day: day,
          ),
          initialChildren: children,
        );

  static const String name = 'ProgramDayRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProgramDayRouteArgs>();
      return ProgramDayScreen(
        key: args.key,
        day: args.day,
      );
    },
  );
}

class ProgramDayRouteArgs {
  const ProgramDayRouteArgs({
    this.key,
    required this.day,
  });

  final Key? key;

  final DayModel day;

  @override
  String toString() {
    return 'ProgramDayRouteArgs{key: $key, day: $day}';
  }
}

/// generated route for
/// [ProgressScreen]
class ProgressRoute extends PageRouteInfo<void> {
  const ProgressRoute({List<PageRouteInfo>? children})
      : super(
          ProgressRoute.name,
          initialChildren: children,
        );

  static const String name = 'ProgressRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProgressScreen();
    },
  );
}

/// generated route for
/// [QuizSelectionScreen]
class QuizSelectionRoute extends PageRouteInfo<void> {
  const QuizSelectionRoute({List<PageRouteInfo>? children})
      : super(
          QuizSelectionRoute.name,
          initialChildren: children,
        );

  static const String name = 'QuizSelectionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const QuizSelectionScreen();
    },
  );
}

/// generated route for
/// [RecommendedProgramScreen]
class RecommendedProgramRoute
    extends PageRouteInfo<RecommendedProgramRouteArgs> {
  RecommendedProgramRoute({
    Key? key,
    required ProgramModel recommanedProgram,
    List<PageRouteInfo>? children,
  }) : super(
          RecommendedProgramRoute.name,
          args: RecommendedProgramRouteArgs(
            key: key,
            recommanedProgram: recommanedProgram,
          ),
          initialChildren: children,
        );

  static const String name = 'RecommendedProgramRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<RecommendedProgramRouteArgs>();
      return RecommendedProgramScreen(
        key: args.key,
        recommanedProgram: args.recommanedProgram,
      );
    },
  );
}

class RecommendedProgramRouteArgs {
  const RecommendedProgramRouteArgs({
    this.key,
    required this.recommanedProgram,
  });

  final Key? key;

  final ProgramModel recommanedProgram;

  @override
  String toString() {
    return 'RecommendedProgramRouteArgs{key: $key, recommanedProgram: $recommanedProgram}';
  }
}

/// generated route for
/// [RegisterScreen]
class RegisterRoute extends PageRouteInfo<void> {
  const RegisterRoute({List<PageRouteInfo>? children})
      : super(
          RegisterRoute.name,
          initialChildren: children,
        );

  static const String name = 'RegisterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RegisterScreen();
    },
  );
}

/// generated route for
/// [SavedAndDownloadsScreen]
class SavedAndDownloadsRoute extends PageRouteInfo<void> {
  const SavedAndDownloadsRoute({List<PageRouteInfo>? children})
      : super(
          SavedAndDownloadsRoute.name,
          initialChildren: children,
        );

  static const String name = 'SavedAndDownloadsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SavedAndDownloadsScreen();
    },
  );
}

/// generated route for
/// [SetVideoScreen]
class SetVideoRoute extends PageRouteInfo<SetVideoRouteArgs> {
  SetVideoRoute({
    Key? key,
    required String? videoUrl,
    List<String> instructionList = const [],
    List<PageRouteInfo>? children,
  }) : super(
          SetVideoRoute.name,
          args: SetVideoRouteArgs(
            key: key,
            videoUrl: videoUrl,
            instructionList: instructionList,
          ),
          initialChildren: children,
        );

  static const String name = 'SetVideoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<SetVideoRouteArgs>();
      return SetVideoScreen(
        key: args.key,
        videoUrl: args.videoUrl,
        instructionList: args.instructionList,
      );
    },
  );
}

class SetVideoRouteArgs {
  const SetVideoRouteArgs({
    this.key,
    required this.videoUrl,
    this.instructionList = const [],
  });

  final Key? key;

  final String? videoUrl;

  final List<String> instructionList;

  @override
  String toString() {
    return 'SetVideoRouteArgs{key: $key, videoUrl: $videoUrl, instructionList: $instructionList}';
  }
}

/// generated route for
/// [SplashScreen]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashScreen();
    },
  );
}

/// generated route for
/// [SuccessScreen]
class SuccessRoute extends PageRouteInfo<void> {
  const SuccessRoute({List<PageRouteInfo>? children})
      : super(
          SuccessRoute.name,
          initialChildren: children,
        );

  static const String name = 'SuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SuccessScreen();
    },
  );
}

/// generated route for
/// [UnSubscribeProgramDetailsScreen]
class UnSubscribeProgramDetailsRoute
    extends PageRouteInfo<UnSubscribeProgramDetailsRouteArgs> {
  UnSubscribeProgramDetailsRoute({
    Key? key,
    bool gym = true,
    required String id,
    List<PageRouteInfo>? children,
  }) : super(
          UnSubscribeProgramDetailsRoute.name,
          args: UnSubscribeProgramDetailsRouteArgs(
            key: key,
            gym: gym,
            id: id,
          ),
          initialChildren: children,
        );

  static const String name = 'UnSubscribeProgramDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<UnSubscribeProgramDetailsRouteArgs>();
      return UnSubscribeProgramDetailsScreen(
        key: args.key,
        gym: args.gym,
        id: args.id,
      );
    },
  );
}

class UnSubscribeProgramDetailsRouteArgs {
  const UnSubscribeProgramDetailsRouteArgs({
    this.key,
    this.gym = true,
    required this.id,
  });

  final Key? key;

  final bool gym;

  final String id;

  @override
  String toString() {
    return 'UnSubscribeProgramDetailsRouteArgs{key: $key, gym: $gym, id: $id}';
  }
}

/// generated route for
/// [UpdateProfileScreen]
class UpdateProfileRoute extends PageRouteInfo<void> {
  const UpdateProfileRoute({List<PageRouteInfo>? children})
      : super(
          UpdateProfileRoute.name,
          initialChildren: children,
        );

  static const String name = 'UpdateProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const UpdateProfileScreen();
    },
  );
}

/// generated route for
/// [VideoPlayerScreen]
class VideoPlayerRoute extends PageRouteInfo<VideoPlayerRouteArgs> {
  VideoPlayerRoute({
    Key? key,
    required String videoUrl,
    required bool isFullScreen,
    VideoContollerBarBuilder? barBuilder,
    double? height,
    List<PageRouteInfo>? children,
  }) : super(
          VideoPlayerRoute.name,
          args: VideoPlayerRouteArgs(
            key: key,
            videoUrl: videoUrl,
            isFullScreen: isFullScreen,
            barBuilder: barBuilder,
            height: height,
          ),
          initialChildren: children,
        );

  static const String name = 'VideoPlayerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<VideoPlayerRouteArgs>();
      return VideoPlayerScreen(
        key: args.key,
        videoUrl: args.videoUrl,
        isFullScreen: args.isFullScreen,
        barBuilder: args.barBuilder,
        height: args.height,
      );
    },
  );
}

class VideoPlayerRouteArgs {
  const VideoPlayerRouteArgs({
    this.key,
    required this.videoUrl,
    required this.isFullScreen,
    this.barBuilder,
    this.height,
  });

  final Key? key;

  final String videoUrl;

  final bool isFullScreen;

  final VideoContollerBarBuilder? barBuilder;

  final double? height;

  @override
  String toString() {
    return 'VideoPlayerRouteArgs{key: $key, videoUrl: $videoUrl, isFullScreen: $isFullScreen, barBuilder: $barBuilder, height: $height}';
  }
}

/// generated route for
/// [WeightStepScreen]
class WeightStepRoute extends PageRouteInfo<void> {
  const WeightStepRoute({List<PageRouteInfo>? children})
      : super(
          WeightStepRoute.name,
          initialChildren: children,
        );

  static const String name = 'WeightStepRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WeightStepScreen();
    },
  );
}

/// generated route for
/// [WorkoutCounterScreen]
class WorkoutCounterRoute extends PageRouteInfo<WorkoutCounterRouteArgs> {
  WorkoutCounterRoute({
    Key? key,
    required DayModel day,
    List<PageRouteInfo>? children,
  }) : super(
          WorkoutCounterRoute.name,
          args: WorkoutCounterRouteArgs(
            key: key,
            day: day,
          ),
          initialChildren: children,
        );

  static const String name = 'WorkoutCounterRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WorkoutCounterRouteArgs>();
      return WorkoutCounterScreen(
        key: args.key,
        day: args.day,
      );
    },
  );
}

class WorkoutCounterRouteArgs {
  const WorkoutCounterRouteArgs({
    this.key,
    required this.day,
  });

  final Key? key;

  final DayModel day;

  @override
  String toString() {
    return 'WorkoutCounterRouteArgs{key: $key, day: $day}';
  }
}

/// generated route for
/// [WorkoutLocationScreen]
class WorkoutLocationRoute extends PageRouteInfo<WorkoutLocationRouteArgs> {
  WorkoutLocationRoute({
    Key? key,
    required ProgramModel programModel,
    List<PageRouteInfo>? children,
  }) : super(
          WorkoutLocationRoute.name,
          args: WorkoutLocationRouteArgs(
            key: key,
            programModel: programModel,
          ),
          initialChildren: children,
        );

  static const String name = 'WorkoutLocationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WorkoutLocationRouteArgs>();
      return WorkoutLocationScreen(
        key: args.key,
        programModel: args.programModel,
      );
    },
  );
}

class WorkoutLocationRouteArgs {
  const WorkoutLocationRouteArgs({
    this.key,
    required this.programModel,
  });

  final Key? key;

  final ProgramModel programModel;

  @override
  String toString() {
    return 'WorkoutLocationRouteArgs{key: $key, programModel: $programModel}';
  }
}

/// generated route for
/// [WorkoutScreen]
class WorkoutRoute extends PageRouteInfo<void> {
  const WorkoutRoute({List<PageRouteInfo>? children})
      : super(
          WorkoutRoute.name,
          initialChildren: children,
        );

  static const String name = 'WorkoutRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WorkoutScreen();
    },
  );
}

/// generated route for
/// [WorkoutSetsScreen]
class WorkoutSetsRoute extends PageRouteInfo<WorkoutSetsRouteArgs> {
  WorkoutSetsRoute({
    Key? key,
    required DayModel day,
    List<PageRouteInfo>? children,
  }) : super(
          WorkoutSetsRoute.name,
          args: WorkoutSetsRouteArgs(
            key: key,
            day: day,
          ),
          initialChildren: children,
        );

  static const String name = 'WorkoutSetsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WorkoutSetsRouteArgs>();
      return WorkoutSetsScreen(
        key: args.key,
        day: args.day,
      );
    },
  );
}

class WorkoutSetsRouteArgs {
  const WorkoutSetsRouteArgs({
    this.key,
    required this.day,
  });

  final Key? key;

  final DayModel day;

  @override
  String toString() {
    return 'WorkoutSetsRouteArgs{key: $key, day: $day}';
  }
}

/// generated route for
/// [WorkoutTapScreen]
class WorkoutTapRoute extends PageRouteInfo<void> {
  const WorkoutTapRoute({List<PageRouteInfo>? children})
      : super(
          WorkoutTapRoute.name,
          initialChildren: children,
        );

  static const String name = 'WorkoutTapRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WorkoutTapScreen();
    },
  );
}
