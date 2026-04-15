import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/routing/router.dart';
import 'core/lang/app_localizations.dart';
import 'core/lang/language_cubit.dart';
import 'core/utils/app_constants.dart';
import 'core/network/connectivity_cubit.dart';
import 'core/network/connectivity_state.dart';

class LayanApp extends StatelessWidget {
  const LayanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ConnectivityCubit()),
        BlocProvider(create: (_) => LanguageCubit()),
      ],
      child: ScreenUtilInit(
        designSize: _getDesignSize(context),
        minTextAdapt: true,
        splitScreenMode: true,
        useInheritedMediaQuery: true,
        rebuildFactor: (old, data) => true,
        builder: (context, child) {
          return BlocListener<ConnectivityCubit, ConnectivityState>(
            listener: (context, state) {
              final loc = AppLocalizations.of(context);
              if (state is ConnectivityDisconnected) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        const Icon(Icons.wifi_off, color: Colors.white),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            loc?.noInternet ?? 'No internet connection',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    backgroundColor: Colors.red.shade700,
                    duration: const Duration(days: 1),
                    behavior: SnackBarBehavior.floating,
                    action: SnackBarAction(
                      label: loc?.dismiss ?? 'DISMISS',
                      textColor: Colors.white,
                      onPressed: () {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      },
                    ),
                  ),
                );
              } else if (state is ConnectivityConnected) {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        const Icon(Icons.wifi, color: Colors.white),
                        const SizedBox(width: 12),
                        Text(
                          loc?.connectionRestored ?? 'Connection restored',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    backgroundColor: Colors.green.shade700,
                    duration: const Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            child: GestureDetector(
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
                child: BlocBuilder<LanguageCubit, Locale>(
                  builder: (context, locale) {
                    return MaterialApp.router(
                      locale: locale,
                      localizationsDelegates: AppLocalizations.localizationsDelegates,
                      supportedLocales: AppLocalizations.supportedLocales,
                      localeListResolutionCallback: (locales, supportedLocales) {
                        return locale;
                      },
                      debugShowCheckedModeBanner: false,
                      theme: ThemeData(
                        fontFamily: GoogleFonts.ibmPlexSansArabic().fontFamily,
                        textTheme: _buildTextTheme(),
                        scaffoldBackgroundColor: const Color(0xFF051129),
                      ),
                      routerConfig: router,
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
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