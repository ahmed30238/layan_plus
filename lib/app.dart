import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/routing/router.dart';
import 'core/lang/app_localizations.dart';
import 'core/utils/app_constants.dart';

class LayanApp extends StatelessWidget {
  const LayanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: _getDesignSize(context),
      minTextAdapt: true,
      splitScreenMode: true,
      useInheritedMediaQuery: true,
      rebuildFactor: (old, data) => true,
      builder: (context, child) {
        return GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus!.unfocus(),
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: Platform.isIOS
                ? SystemUiOverlayStyle.light
                : SystemUiOverlayStyle(
                    systemNavigationBarColor: Theme.of(
                      context,
                    ).colorScheme.onSurface,
                    systemNavigationBarIconBrightness: Brightness.light,
                    statusBarIconBrightness: Brightness.light,
                    statusBarColor: Colors.transparent,
                  ),
            child: MaterialApp.router(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                fontFamily: 'Cairo',
                textTheme: _buildTextTheme(),
                scaffoldBackgroundColor: const Color(0xFF051129),
              ),
              routerConfig: router,
              // home: const MainLayout(),
              // home: const ChallengeArenaScreen(),
            ),
          ),
        );
      },
    );
  }

  Size _getDesignSize(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;

    if (shortestSide < 600) {
      return const Size(
        AppConstants.mobileDesignWidth,
        AppConstants.mobileDesignHeight,
      );
    } else {
      return const Size(
        AppConstants.tabletDesignWidth,
        AppConstants.tabletDesignHeight,
      );
    }
  }

  TextTheme _buildTextTheme() {
    return TextTheme(
      displayLarge: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.bold),
      displaySmall: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
      headlineLarge: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w600),
      headlineMedium: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
      headlineSmall: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
      titleLarge: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
      titleMedium: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
      titleSmall: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(fontSize: 16.sp),
      bodyMedium: TextStyle(fontSize: 14.sp),
      bodySmall: TextStyle(fontSize: 12.sp),
      labelLarge: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
      labelMedium: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w500),
      labelSmall: TextStyle(fontSize: 10.sp, fontWeight: FontWeight.w500),
    );
  }
}
