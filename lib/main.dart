import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/di/injection.dart';
import 'core/shared_widgets/loading_widget.dart';
import 'core/storage/hive_helper.dart';
import 'core/storage/secure_storage.dart';
import 'core/theme/app_themes.dart';
import 'features/profile/presentation/profile/bloc/profile_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loader_overlay/loader_overlay.dart';

import 'core/flavors/base_app_flavor.dart';
import 'core/router/router.dart';
import 'features/subscriptions/presentation/bloc/subscriptions_bloc.dart';
import 'features/terms/presentation/bloc/terms_bloc.dart';

void main({BaseAppFlavor? flavor}) async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  //await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //debugPrint("firebase toke ${Firebase.apps.first.options}");
  await configureDependencies(flavor: flavor);
  await getIt.get<HiveHelper>().init();
  //await NotificationServices.init();
  Locale locale = await getIt.get<SecureStorage>().locale;
  runApp(EasyLocalization(
    path: "assets/langs",
    supportedLocales: const [Locale('en', 'US'), Locale('ar', 'EG')],
    startLocale: locale,
    child: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Future<String> _getGoogleFonts() async {
    GoogleFonts.pendingFonts([
      GoogleFonts.poppins(),
      GoogleFonts.inter(),
      GoogleFonts.workSans(),
    ]);
    return '';
  }

  @override
  void initState() {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    _getGoogleFonts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (ctx, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                lazy: false, //! will open just one  time when app start
                create: (context) =>
                    getIt.get<ProfileBloc>()..add(ProfileEvent.started()),
              ),
              BlocProvider(
                lazy: false,
                create: (context) =>
                    getIt.get<TermsBloc>()..add(TermsEvent.started()),
              ),
              BlocProvider(
                lazy: false,
                create: (context) => getIt.get<SubscriptionsBloc>()
                  ..add(SubscriptionsEvent.started()),
              )
            ],
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                FocusScopeNode currentFocus = FocusScope.of(context);

                if (!currentFocus.hasPrimaryFocus &&
                    currentFocus.focusedChild != null) {
                  FocusManager.instance.primaryFocus?.unfocus();
                }
              },
              child: MaterialApp(
                debugShowCheckedModeBanner: false,
                home: LoaderOverlay(
                  overlayColor: Colors.black.withValues(alpha: 0.5),
                  overlayWidgetBuilder: (_) => const LoadingWidget(),
                  child: MaterialApp.router(
                    title: 'Forma',
                    localizationsDelegates: context.localizationDelegates,
                    supportedLocales: context.supportedLocales,
                    locale: context.locale,
                    debugShowCheckedModeBanner: false,
                    theme: AppThemes.lightTheme,
                    routerConfig: getIt.get<AppRouter>().config(),
                  ),
                ),
              ),
            ),
          );
        });
  }
}
