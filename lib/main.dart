import 'package:car_store_app/core/cubit/theme_cubit.dart';
import 'package:car_store_app/core/utils/theme/light/light_theme.dart';
import 'package:car_store_app/core/services/dependecies.dart';
import 'package:car_store_app/core/services/shared_preferences_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/route/app_route.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesService.init();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocBuilder<ThemeCubit, ThemeState>(
          bloc: getIt<ThemeCubit>(),
          builder: (context, themeState) {
            final bool isDark = themeState is DarkTheme;
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light(isArabic: false),
              darkTheme: AppTheme.dark(isArabic: false),
              themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
              routerConfig: AppRoute.router,
            );
          },
        );
      },
    );
  }
}
