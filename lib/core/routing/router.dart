import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/features/adventures_screen/view_model/adventures_cubit.dart';
import 'package:layan_plus/features/auth/forgot_password_screen/view/forgot_password_view.dart';
import 'package:layan_plus/features/auth/login/view_model/login_cubit.dart';
import 'package:layan_plus/features/auth/sign_up/view/parent_sign_up_screen.dart';
import 'package:layan_plus/features/auth/sign_up/view_model/parent_sign_up_cubit.dart';
import 'package:layan_plus/features/on_boarding/view/onboarding_page.dart';
import 'package:layan_plus/features/children/view_model/children_cubit.dart';
import 'package:layan_plus/features/pin_entry_view/view/pin_entry_view.dart';
import 'package:layan_plus/features/quiz_result_view/view/quiz_result_view.dart';
import 'package:layan_plus/features/quiz_screen/view/prophet_questions_competition_view.dart';
import 'package:layan_plus/features/quiz_selection_screen/view/quiz_selection_view.dart';
import 'package:layan_plus/features/splash_screen/view/splash_screen.dart';
import 'package:layan_plus/features/stories/models/get_stories_retrieve/get_stories_retrieve_model.dart';
import 'package:layan_plus/features/stories/view_model/audio_cubit.dart';
import 'package:layan_plus/features/stories/view_model/stories_cubit.dart';
import 'package:layan_plus/features/story_details_screen/view/story_details_screen.dart';
import 'package:layan_plus/features/story_reader_screen/view/story_reader_screen.dart';
import 'package:layan_plus/features/subscription_plan_page/view/subscription_plan_view.dart';
import 'package:layan_plus/features/subscription_plan_page/view/checkout_screen.dart';
import 'package:layan_plus/features/subscription_plan_page/view_model/subscription_cubit.dart';
import 'package:layan_plus/features/trivia/view_model/trivia_cubit.dart';
import 'package:layan_plus/features/trivia/view/trivia_page.dart';
import '../../features/auth/login/view/login_screen.dart';
import '../../features/layout/view/layout_view.dart';
import '../../features/on_boarding/view/onboarding_cubit.dart';
import '../../features/parent_dashboard/view/dashboard_layout.dart';
import '../../features/parent_dashboard/view/parent_dashboard_view.dart';
import '../../features/parent_dashboard/view_model/navigation_cubit.dart';
import '../../features/profile/view/profile_view.dart';
import '../../features/profile_selection_screen/view/profile_selection_screen_view.dart';
import '../../features/quiz_screen/view_model/quiz_cubit.dart';
import '../../features/quiz_screen/view_model/word_game_cubit.dart';
import '../../features/quiz_screen/word_game_view/word_game.dart';
import '../../features/story_details_screen/view/pre_reading_story.dart';
import '../../features/wheel_of_luck/view/wheel_of_luck.dart';
import '../../features/wheel_of_luck/view_model/wheel_of_luck_cubit.dart';

final router = GoRouter(
  initialLocation: RoutePaths.splashScreen,
  routes: [
    GoRoute(
      path: RoutePaths.homePath,
      builder: (context, state) => const MainLayout(),
    ),
    // GoRoute(path: '/', builder: (context, state) => const MainLayout()),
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
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final childName = extra?['childName'] as String?;
        final childAvatar = extra?['childAvatar'] as String?;
        final animalCodes = extra?['animalCodes'] as List<String>?;

        return BlocProvider(
          create: (context) => ChildrenCubit()..fetchAvailableAnimals(),
          child: ChildPinEntryScreen(
            childName: childName,
            childAvatar: childAvatar,
            animalCodes: animalCodes,
          ),
        );
      },
    ),
    GoRoute(
      path: RoutePaths.splashScreen,
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      path: RoutePaths.storyReaderScreen,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final storyId = extra?['storyId'] as String? ?? '-1';
        final storiesCubit = extra?['storiesCubit'] as StoriesCubit?;
        final storyModel = extra?['storyModel'] as GetStoriesRetrieveModel?;
        final audioCubit = extra?['audioCubit'] as AudioCubit?;
        
        return MultiBlocProvider(
          providers: [
            BlocProvider.value(
              value: audioCubit ?? AudioCubit()..initialize(),
            ),
            BlocProvider.value(
              value: storiesCubit ?? StoriesCubit(),
            ),
          ],
          child: StoryReaderScreen(
            storyId: storyId,
            storyModel: storyModel,
          ),
        );
      },
    ),
    GoRoute(
      path: RoutePaths.storyDetailsScreen,
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;
        return BlocProvider(
          create: (context) => AdventuresCubit(),
          child: StoryDetailsScreen(adventureId: data['adventureId']),
        );
      },
    ),
    GoRoute(
      path: RoutePaths.preReadingStory,
      builder: (context, state) {
        final storyId = state.extra as String? ?? "-1";

        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => AudioCubit()..initialize()),
            BlocProvider(create: (context) => StoriesCubit()),
          ],
          child: PreReadingStory(storyId: storyId),
        );
      },
    ),
    GoRoute(
      path: RoutePaths.onBoardingScreen,
      builder: (context, state) => BlocProvider(
        create: (context) => OnboardingCubit(),
        child: OnboardingPage(),
      ),
    ),
    GoRoute(
      path: RoutePaths.quizResultScreen,
      builder: (context, state) => QuizResultsScreen(),
    ),
    GoRoute(
      path: RoutePaths.subscriptionPlansPage,
      builder: (context, state) => BlocProvider(
        create: (context) => SubscriptionCubit(),
        child: const SubscriptionPlansPage(),
      ),
    ),
    GoRoute(
      path: RoutePaths.checkoutScreen,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        return BlocProvider(
          create: (context) => SubscriptionCubit(),
          child: CheckoutScreen(
            planId: extra?['planId'] ?? 0,
            planName: extra?['planName'] ?? '',
            price: extra?['price'] ?? '0',
            currency: extra?['currency'] ?? 'ر.س',
            isAnnual: extra?['isAnnual'] ?? true,
            features: (extra?['features'] as List?)?.cast<String>() ?? [],
          ),
        );
      },
    ),
    GoRoute(
      path: RoutePaths.profileSelectionView,
      builder: (context, state) => ProfileSelectionScreen(),
    ),
    GoRoute(
      path: RoutePaths.loginScreen,
      builder: (context, state) =>
          BlocProvider(create: (context) => LoginCubit(), child: LoginScreen()),
    ),
    GoRoute(
      path: RoutePaths.signUpScreen,
      builder: (context, state) => BlocProvider(
        create: (context) => ParentSignUpCubit(),
        child: const ParentSignUpScreen(),
      ),
    ),
    GoRoute(
      path: RoutePaths.forgotPasswordView,
      builder: (context, state) => ForgotPasswordScreen(),
    ),
    GoRoute(
      path: RoutePaths.parentDashboard,
      builder: (context, state) => ParentDashboard(),
    ),
    GoRoute(
      path: RoutePaths.quizScreen,
      builder: (context, state) => BlocProvider(
        create: (context) => QuizCubit()..startQuiz(),
        child: ProphetsQuestionCompetitionView(),
      ),
    ),
    GoRoute(
      path: RoutePaths.wordGameView,
      builder: (context, state) => BlocProvider(
        create: (context) => WordGameCubit(),
        child: const WordGameView(),
      ),
    ),
    GoRoute(
      path: RoutePaths.triviaGame,
      builder: (context, state) => BlocProvider(
        create: (context) => TriviaCubit(),
        child: const TriviaPage(),
      ),
    ),
    GoRoute(
      path: RoutePaths.quizSelectionScreen,
      builder: (context, state) {
        final title = state.extra as String?;
        return QuizSelectionScreen(title: title ?? '');
      },
    ),

    GoRoute(
      path: RoutePaths.dashBoardLayout,
      builder: (context, state) => BlocProvider(
        create: (context) => DashBoardBottomNavCubit(),
        child: DashBoardLayout(),
      ),
    ),
    GoRoute(
      path: RoutePaths.wheelOfLuck,
      builder: (context, state) => BlocProvider(
        create: (context) => WheelOfLuckCubit(),
        child: WheelOfLuckPage(),
      ),
    ),
  ],
  // Optional: Handle errors
  // errorBuilder: (context, state) => const ErrorScreen(),
);
