import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/routing/router.dart';

class LayanApp extends StatelessWidget {
  const LayanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus!.unfocus,
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              fontFamily: 'Cairo',
              scaffoldBackgroundColor: const Color(0xFF051129),
            ),
            routerConfig: router,
            // home: const MainLayout(),
            // home: const ChallengeArenaScreen(),
          ),
        );
      },
    );
  }
}
