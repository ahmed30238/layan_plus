import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/features/pin_entry_view/view/pin_entry_view.dart';
import 'package:layan_plus/features/quiz_result_view/view/quiz_result_view.dart';
import 'package:layan_plus/features/quiz_screen/view/quiz_screen.dart';

import '../../features/profile/view/profile_view.dart';
import '../../features/profile_selection_screen/view/profile_selection_screen_view.dart';
import '../../features/wheel_of_luck/view/wheel_of_luck.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const QuizResultsScreen()),
    GoRoute(
      path: '/profile_selection_screen',
      builder: (context, state) {
        return ProfileSelectionScreen();
      },
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: "/wheel_of_luck_screen",
      builder: (context, state) => WheelOfLuckPage(),
    ),
    GoRoute(
      path: RoutePaths.pinEntryScreen,
      builder: (context, state) => ChildPinEntryScreen(),
    ),
  ],
  // Optional: Handle errors
  // errorBuilder: (context, state) => const ErrorScreen(),
);
