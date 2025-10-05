// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/auth/data/datasources/auth_datasource_impl.dart'
    as _i543;
import '../../features/auth/data/datasources/base_auth_datasource.dart'
    as _i1032;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/base_auth_repository.dart'
    as _i663;
import '../../features/auth/domain/usecase/login_usecase.dart' as _i911;
import '../../features/auth/domain/usecase/register_usecase.dart' as _i769;
import '../../features/auth/domain/usecase/send_otp_usecase.dart' as _i84;
import '../../features/auth/presentation/login/bloc/login_bloc.dart' as _i204;
import '../../features/auth/presentation/register/bloc/register_bloc.dart'
    as _i1034;
import '../../features/calculator/data/repositories/calculator_repository_impl.dart'
    as _i589;
import '../../features/calculator/domain/repositories/base_calculator_repository.dart'
    as _i783;
import '../../features/calculator/domain/usecase/calculate_tdee_usecase.dart'
    as _i776;
import '../../features/calculator/presentation/screens/calcultor-steps/bloc/calcultor_steps_bloc.dart'
    as _i231;
import '../../features/forma/data/datasources/base_forma_datasource.dart'
    as _i691;
import '../../features/forma/data/datasources/forma_datasource_impl.dart'
    as _i404;
import '../../features/forma/data/repositories/forma_repository_impl.dart'
    as _i234;
import '../../features/forma/domain/repositories/base_forma_repository.dart'
    as _i162;
import '../../features/forma/domain/usecase/get_forma_programs_usecase.dart'
    as _i685;
import '../../features/forma/domain/usecase/get_questions_usecase.dart'
    as _i629;
import '../../features/forma/domain/usecase/get_recommended_program_usecase.dart'
    as _i983;
import '../../features/forma/presentation/forma/bloc/forma_programs_bloc.dart'
    as _i139;
import '../../features/forma/presentation/forma_quiz/bloc/quiz_bloc.dart'
    as _i596;
import '../../features/learn/data/datasources/base_learn_datasource.dart'
    as _i220;
import '../../features/learn/data/datasources/learn_datasource_impl.dart'
    as _i53;
import '../../features/learn/data/repositories/learn_repository_impl.dart'
    as _i863;
import '../../features/learn/domain/repositories/base_learn_repository.dart'
    as _i584;
import '../../features/learn/domain/usecase/get_modules_list_usecase.dart'
    as _i13;
import '../../features/learn/presentation/screens/education-details/bloc/education_details_bloc.dart'
    as _i992;
import '../../features/profile/data/datasources/base_profile_datasource.dart'
    as _i381;
import '../../features/profile/data/datasources/profile_datasource_impl.dart'
    as _i812;
import '../../features/profile/data/repositories/profile_repository_impl.dart'
    as _i334;
import '../../features/profile/domain/repositories/base_profile_repository.dart'
    as _i185;
import '../../features/profile/domain/usecase/get_user_profile_usecase.dart'
    as _i91;
import '../../features/profile/domain/usecase/logout_usecase.dart' as _i383;
import '../../features/profile/domain/usecase/update_user_profile_usecase.dart'
    as _i166;
import '../../features/profile/presentation/profile/bloc/profile_bloc.dart'
    as _i231;
import '../../features/program-day/data/datasources/base_program_day_datasource.dart'
    as _i1;
import '../../features/program-day/data/datasources/program_day_datasource_impl.dart'
    as _i344;
import '../../features/program-day/data/repositories/program_day_repository_impl.dart'
    as _i892;
import '../../features/program-day/domain/repositories/base_program_day_repository.dart'
    as _i328;
import '../../features/program-details/data/datasources/base_program_details_datasource.dart'
    as _i351;
import '../../features/program-details/data/datasources/program_details_datasource_impl.dart'
    as _i1009;
import '../../features/program-details/data/repositories/program_details_repository_impl.dart'
    as _i361;
import '../../features/program-details/domain/repositories/base_program_details_repository.dart'
    as _i469;
import '../../features/program-details/domain/usecase/get_package_details_usecase.dart'
    as _i596;
import '../../features/program-details/presentation/preview-program/bloc/preview_program_bloc.dart'
    as _i773;
import '../../features/program-details/presentation/unsubscribe-program/bloc/unsubscribe_program_bloc.dart'
    as _i462;
import '../../features/progress/add-photos-progress/data/datasources/base_progress_datasource.dart'
    as _i1005;
import '../../features/progress/add-photos-progress/data/datasources/progress_datasource_impl.dart'
    as _i861;
import '../../features/progress/add-photos-progress/data/repositories/progress_repository_impl.dart'
    as _i682;
import '../../features/progress/add-photos-progress/domain/repositories/base_progress_repository.dart'
    as _i791;
import '../../features/progress/add-photos-progress/presentation/bloc/add_photo_progress_bloc.dart'
    as _i442;
import '../../features/progress/compare-progress/presentation/bloc/compare_progress_bloc.dart'
    as _i924;
import '../../features/saved-items/data/datasources/local/base_saved_items_local_source.dart'
    as _i7;
import '../../features/saved-items/data/datasources/local/saved_items_local_impl.dart'
    as _i143;
import '../../features/saved-items/data/datasources/network/base_saved_items_network_source.dart'
    as _i349;
import '../../features/saved-items/data/datasources/network/saved_items_network_impl.dart'
    as _i104;
import '../../features/saved-items/data/repositories/saved_items_repository_impl.dart'
    as _i816;
import '../../features/saved-items/domain/repositories/base_saved_items_repository.dart'
    as _i987;
import '../../features/saved-items/domain/usecase/dowload_item_usecase.dart'
    as _i816;
import '../../features/saved-items/domain/usecase/get_dowload_items_usecase.dart'
    as _i315;
import '../../features/saved-items/domain/usecase/get_saved_items_usecase.dart'
    as _i589;
import '../../features/saved-items/domain/usecase/save_item_usecase.dart'
    as _i901;
import '../../features/saved-items/presentation/bloc/saved_and_dowloads_bloc.dart'
    as _i455;
import '../../features/splash/data/datasources/base_splash_datasource.dart'
    as _i269;
import '../../features/splash/data/datasources/splash_datasource_impl.dart'
    as _i718;
import '../../features/subscriptions/data/datasources/base_subscriptions_datasource.dart'
    as _i280;
import '../../features/subscriptions/data/datasources/subscriptions_datasource_impl.dart'
    as _i253;
import '../../features/subscriptions/data/repositories/subscriptions_repository_impl.dart'
    as _i268;
import '../../features/subscriptions/domain/repositories/base_subscriptions_repository.dart'
    as _i323;
import '../../features/subscriptions/domain/usecase/get_user_subcription_list_usecase.dart'
    as _i118;
import '../../features/subscriptions/domain/usecase/subscripe_to_package_usecase.dart'
    as _i76;
import '../../features/subscriptions/presentation/bloc/subscriptions_bloc.dart'
    as _i77;
import '../../features/terms/data/datasources/base_terms_datasource.dart'
    as _i117;
import '../../features/terms/data/datasources/terms_datasource_impl.dart'
    as _i795;
import '../../features/terms/data/repositories/terms_repository_impl.dart'
    as _i665;
import '../../features/terms/domain/repositories/base_terms_repository.dart'
    as _i661;
import '../../features/terms/domain/usecase/get_terms_usecase.dart.dart'
    as _i567;
import '../../features/terms/presentation/bloc/terms_bloc.dart' as _i317;
import '../../features/video-player/bloc/video_player_bloc.dart' as _i763;
import '../../features/workout/data/datasources/base_workout_datasource.dart'
    as _i858;
import '../../features/workout/data/datasources/workout_datasource_impl.dart'
    as _i586;
import '../../features/workout/data/repositories/workout_repository_impl.dart'
    as _i827;
import '../../features/workout/domain/repositories/base_workout_repository.dart'
    as _i852;
import '../../features/workout/domain/usecase/update_workout_progress_usecase.dart'
    as _i407;
import '../../features/workout/presentation/workout_counter/bloc/workout_conter_bloc.dart'
    as _i238;
import '../../features/workout/presentation/workout_sets/bloc/log_weight/log_weight_bloc.dart'
    as _i877;
import '../../features/workout/presentation/workout_sets/bloc/overview/overview_bloc.dart'
    as _i16;
import '../../features/workout/presentation/workout_sets/bloc/story_status/story_status_bloc.dart'
    as _i937;
import '../../features/workout/presentation/workout_sets/bloc/switch_bloc/switch_bloc.dart'
    as _i735;
import '../../features/workout/presentation/workout_sets/bloc/update_workout_progress/bloc/update_workout_progress_bloc.dart'
    as _i790;
import '../../features/workout/presentation/workout_sets/bloc/workout_story/workout_story_bloc.dart'
    as _i297;
import '../flavors/development_app_flavor.dart' as _i663;
import '../flavors/production_app_flavor.dart' as _i165;
import '../network/dio_helper.dart' as _i172;
import '../network/network_interface.dart' as _i490;
import '../router/router.dart' as _i285;
import '../storage/hive_helper.dart' as _i590;
import '../storage/secure_storage.dart' as _i619;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i442.AddPhotoProgressBloc>(() => _i442.AddPhotoProgressBloc());
    gh.factory<_i924.CompareProgressBloc>(() => _i924.CompareProgressBloc());
    gh.factory<_i763.VideoPlayerBloc>(() => _i763.VideoPlayerBloc());
    gh.factory<_i238.WorkoutCounterBloc>(() => _i238.WorkoutCounterBloc());
    gh.factory<_i937.StoryStatusBloc>(() => _i937.StoryStatusBloc());
    gh.factory<_i297.WorkoutStoryBloc>(() => _i297.WorkoutStoryBloc());
    gh.factory<_i790.UpdateWorkoutProgressBloc>(
        () => _i790.UpdateWorkoutProgressBloc());
    gh.factory<_i735.SwitchBloc>(() => _i735.SwitchBloc());
    gh.singleton<_i663.DevelopmentAppFlavor>(
        () => _i663.DevelopmentAppFlavor());
    gh.singleton<_i165.ProductionAppFlavor>(() => _i165.ProductionAppFlavor());
    gh.singleton<_i285.AppRouter>(() => _i285.AppRouter());
    gh.singleton<_i590.HiveHelper>(() => _i590.HiveHelper());
    gh.singleton<_i619.SecureStorage>(() => _i619.SecureStorage());
    gh.factory<_i349.BaseSavedItemsNetworkSource>(
        () => _i104.BaseSavedItemsNetworkSourceImpl());
    gh.factory<_i1.BaseProgramDayDataSource>(
        () => _i344.BaseProgramDayDataSourceImpl());
    gh.factory<_i220.BaseLearnDataSource>(() => _i53.LearnDataSourceImpl());
    gh.factory<_i269.BaseSplashDataSource>(() => _i718.SplashDataSourceImpl());
    gh.factory<_i783.BaseCalculatorRepository>(
        () => _i589.CalculatorRepositoryImpl());
    gh.factory<_i584.BaseLearnRepository>(() => _i863.LearnRepositoryImpl());
    gh.factory<_i791.BaseProgressRepository>(
        () => _i682.ProgressRepositoryImpl());
    gh.factory<_i987.BaseSavedItemsRepository>(
        () => _i816.BaseSavedItemsRepositoryImpl(
              gh<_i590.HiveHelper>(),
              gh<_i349.BaseSavedItemsNetworkSource>(),
            ));
    gh.factory<_i1005.BaseProgressDataSource>(
        () => _i861.ProgressDataSourceImpl());
    gh.factory<_i7.BaseSavedItemsLocalSource>(
        () => _i143.BBaseSavedItemsLocalSourceImpl());
    gh.factory<_i328.BaseProgramDayRepository>(
        () => _i892.BaseProgramDayRepositoryImpl());
    gh.lazySingleton<_i490.BaseNetwork>(() => _i172.DioHelper());
    gh.factory<_i381.BaseProfileDataSource>(
        () => _i812.ProfileDataSourceImpl(gh<_i490.BaseNetwork>()));
    gh.factory<_i776.CalculateTdeeUseCase>(() => _i776.CalculateTdeeUseCase(
        repository: gh<_i783.BaseCalculatorRepository>()));
    gh.factory<_i1032.BaseAuthDataSource>(
        () => _i543.AuthDataSourceImpl(gh<_i490.BaseNetwork>()));
    gh.factory<_i117.BaseTermsDataSource>(
        () => _i795.TermsDataSourceImpl(gh<_i490.BaseNetwork>()));
    gh.factory<_i691.BaseFormaDataSource>(
        () => _i404.FormaDataSourceImpl(gh<_i490.BaseNetwork>()));
    gh.factory<_i280.BaseSubscriptionsDataSource>(
        () => _i253.SubscriptionsDataSourceImpl(gh<_i490.BaseNetwork>()));
    gh.factory<_i13.GetModulesListUseCase>(() => _i13.GetModulesListUseCase(
        repository: gh<_i584.BaseLearnRepository>()));
    gh.factory<_i816.DownloadItemUsecase>(() => _i816.DownloadItemUsecase(
        repository: gh<_i987.BaseSavedItemsRepository>()));
    gh.factory<_i315.GetDownloadItemsListUsecase>(() =>
        _i315.GetDownloadItemsListUsecase(
            repository: gh<_i987.BaseSavedItemsRepository>()));
    gh.factory<_i589.GetSavedItemsListUsecase>(() =>
        _i589.GetSavedItemsListUsecase(
            repository: gh<_i987.BaseSavedItemsRepository>()));
    gh.factory<_i901.SaveItemUsecase>(() => _i901.SaveItemUsecase(
        repository: gh<_i987.BaseSavedItemsRepository>()));
    gh.factory<_i858.BaseWorkoutDataSource>(() => _i586.WorkoutDataSourceImpl(
          gh<_i490.BaseNetwork>(),
          gh<_i619.SecureStorage>(),
        ));
    gh.factory<_i661.BaseTermsRepository>(
        () => _i665.TermsRepositoryImpl(gh<_i117.BaseTermsDataSource>()));
    gh.factory<_i852.BaseWorkoutRepository>(
        () => _i827.WorkoutRepositoryImpl(gh<_i858.BaseWorkoutDataSource>()));
    gh.factory<_i185.BaseProfileRepository>(() => _i334.ProfileRepositoryImpl(
          gh<_i381.BaseProfileDataSource>(),
          gh<_i619.SecureStorage>(),
        ));
    gh.factory<_i351.BaseProgramDetailsDataSource>(
        () => _i1009.ProgramDetailsDataSourceImpl(gh<_i490.BaseNetwork>()));
    gh.factory<_i992.EducationDetailsBloc>(
        () => _i992.EducationDetailsBloc(gh<_i13.GetModulesListUseCase>()));
    gh.factory<_i162.BaseFormaRepository>(
        () => _i234.FormaRepositoryImpl(gh<_i691.BaseFormaDataSource>()));
    gh.factory<_i407.UpdateWorkoutProgressUsecase>(() =>
        _i407.UpdateWorkoutProgressUsecase(
            repository: gh<_i852.BaseWorkoutRepository>()));
    gh.factory<_i663.BaseAuthRepository>(() => _i153.AuthRepositoryImpl(
          gh<_i1032.BaseAuthDataSource>(),
          gh<_i619.SecureStorage>(),
        ));
    gh.factory<_i469.BaseProgramDetailsRepository>(() =>
        _i361.ProgramDetailsRepositoryImpl(
            gh<_i351.BaseProgramDetailsDataSource>()));
    gh.factory<_i596.GetPackageDetailsUsecase>(() =>
        _i596.GetPackageDetailsUsecase(
            gh<_i469.BaseProgramDetailsRepository>()));
    gh.factory<_i231.CalcultorStepsBloc>(
        () => _i231.CalcultorStepsBloc(gh<_i776.CalculateTdeeUseCase>()));
    gh.factory<_i455.SavedAndDowloadsBloc>(() => _i455.SavedAndDowloadsBloc(
          getDownloadItemsList: gh<_i315.GetDownloadItemsListUsecase>(),
          getSavedItemsList: gh<_i589.GetSavedItemsListUsecase>(),
        ));
    gh.factory<_i91.GetUserProfileUsecase>(() => _i91.GetUserProfileUsecase(
        repository: gh<_i185.BaseProfileRepository>()));
    gh.factory<_i383.LogoutUsecase>(() =>
        _i383.LogoutUsecase(repository: gh<_i185.BaseProfileRepository>()));
    gh.factory<_i166.UpdateUserProfileUsecase>(() =>
        _i166.UpdateUserProfileUsecase(
            repository: gh<_i185.BaseProfileRepository>()));
    gh.factory<_i323.BaseSubscriptionsRepository>(
        () => _i268.SubscriptionsRepositoryImpl(
              gh<_i280.BaseSubscriptionsDataSource>(),
              gh<_i619.SecureStorage>(),
            ));
    gh.factory<_i118.GetUserSubcriptionListUsecase>(() =>
        _i118.GetUserSubcriptionListUsecase(
            repository: gh<_i323.BaseSubscriptionsRepository>()));
    gh.factory<_i76.SubscripeToPackageUsecase>(() =>
        _i76.SubscripeToPackageUsecase(
            repository: gh<_i323.BaseSubscriptionsRepository>()));
    gh.factory<_i877.LogWeightBloc>(
        () => _i877.LogWeightBloc(gh<_i407.UpdateWorkoutProgressUsecase>()));
    gh.factory<_i16.OverviewBloc>(
        () => _i16.OverviewBloc(gh<_i407.UpdateWorkoutProgressUsecase>()));
    gh.factory<_i567.GetTermsUsecase>(() =>
        _i567.GetTermsUsecase(repository: gh<_i661.BaseTermsRepository>()));
    gh.factory<_i911.LoginUsecase>(
        () => _i911.LoginUsecase(repository: gh<_i663.BaseAuthRepository>()));
    gh.factory<_i769.RegisterUsecase>(() =>
        _i769.RegisterUsecase(repository: gh<_i663.BaseAuthRepository>()));
    gh.factory<_i84.SendOtpCodeUseCase>(() =>
        _i84.SendOtpCodeUseCase(repository: gh<_i663.BaseAuthRepository>()));
    gh.factory<_i317.TermsBloc>(
        () => _i317.TermsBloc(gh<_i567.GetTermsUsecase>()));
    gh.factory<_i685.GetFormaProgramsUsecase>(() =>
        _i685.GetFormaProgramsUsecase(
            repository: gh<_i162.BaseFormaRepository>()));
    gh.factory<_i629.GetQuestionsUseCase>(() =>
        _i629.GetQuestionsUseCase(repository: gh<_i162.BaseFormaRepository>()));
    gh.factory<_i983.GetRecommendedProgramUsecase>(() =>
        _i983.GetRecommendedProgramUsecase(
            repository: gh<_i162.BaseFormaRepository>()));
    gh.factory<_i231.ProfileBloc>(() => _i231.ProfileBloc(
          getUserProfile: gh<_i91.GetUserProfileUsecase>(),
          updateUserProfile: gh<_i166.UpdateUserProfileUsecase>(),
          logout: gh<_i383.LogoutUsecase>(),
        ));
    gh.factory<_i77.SubscriptionsBloc>(() => _i77.SubscriptionsBloc(
          gh<_i118.GetUserSubcriptionListUsecase>(),
          gh<_i76.SubscripeToPackageUsecase>(),
        ));
    gh.factory<_i773.PreviewProgramBloc>(
        () => _i773.PreviewProgramBloc(gh<_i596.GetPackageDetailsUsecase>()));
    gh.factory<_i462.UnsubscribeProgramBloc>(() =>
        _i462.UnsubscribeProgramBloc(gh<_i596.GetPackageDetailsUsecase>()));
    gh.factory<_i596.QuizBloc>(() => _i596.QuizBloc(
          getQuestions: gh<_i629.GetQuestionsUseCase>(),
          getRecommendedProgram: gh<_i983.GetRecommendedProgramUsecase>(),
        ));
    gh.factory<_i139.FormaProgramsBloc>(
        () => _i139.FormaProgramsBloc(gh<_i685.GetFormaProgramsUsecase>()));
    gh.factory<_i1034.RegisterBloc>(
        () => _i1034.RegisterBloc(gh<_i769.RegisterUsecase>()));
    gh.factory<_i204.LoginBloc>(() => _i204.LoginBloc(
          gh<_i84.SendOtpCodeUseCase>(),
          gh<_i911.LoginUsecase>(),
        ));
    return this;
  }
}
