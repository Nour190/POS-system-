import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pos_system/features/home/presentation/pages/pos_home_page.dart';
import 'package:pos_system/features/layout/presentation/app_body_layout.dart';
import 'core/di/injection_container.dart';
import 'core/managers/app_locale_cubit.dart';
import 'core/managers/app_theme_manager.dart';
import 'core/localization/app_locale_manager.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/auth/presentation/pages/pin_login_page.dart';
import 'package:pos_system/core/managers/global_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize easy localization
  await EasyLocalization.ensureInitialized();

  // Setup dependency injection
  setupServiceLocator();

  runApp(
    EasyLocalization(
      supportedLocales: AppLocaleManager.supportedLocales,
      path: 'assets/translations',
      fallbackLocale: AppLocaleManager.fallbackLocale,
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ThemeCubit()),
        BlocProvider(create: (_) => LocaleCubit()),
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => GlobalCubit()), // Added GlobalCubit
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return ScreenUtilInit(
                designSize: const Size(1194, 834),
                minTextAdapt: true,
                splitScreenMode: true,
                builder: (context, child) {
                  return MaterialApp(
                    title: 'POS System',
                    localizationsDelegates: context.localizationDelegates,
                    supportedLocales: context.supportedLocales,
                    locale: locale,
                    theme: lightTheme,
                    darkTheme: darkTheme,
                    themeMode: themeMode,
                    scrollBehavior: const ScrollBehavior().copyWith(
                      scrollbars: false, // Disable all scrollbars
                    ),
                    home: const AppBodyLayout(), // Changed home to POS page
                    routes: {
                      '/appLayout': (context) => const AppBodyLayout(),
                      '/login': (context) => const PinLoginPage(),
                      '/pos': (context) => const PosHomePage(),
                    },
                    debugShowCheckedModeBanner: false,
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
