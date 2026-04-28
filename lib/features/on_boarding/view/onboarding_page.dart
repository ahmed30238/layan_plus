import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'onboarding_cubit.dart';
import 'onboarding_screen_one.dart';
import 'onboarding_screen_three.dart';
import 'onboarding_screen_two.dart';
import 'onboarding_state.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skip() {
    // Navigate to main layout and mark onboarding as completed
    context.read<OnboardingCubit>().completeOnboarding().then((_) {
      if (mounted) {
        context.go('/');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: const Color(0xFF0A0C1A),
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: [
                OnboardingScreenOne(
                  onNext: _nextPage,
                  onSkip: _skip,
                  currentPage: 0,
                ),
                OnboardingScreenTwo(
                  onNext: _nextPage,
                  onSkip: _skip,
                  currentPage: 1,
                ),
                OnboardingScreenThree(
                  onStart: () {
                    // Mark onboarding as completed and navigate to main layout
                    context.read<OnboardingCubit>().completeOnboarding().then((
                      _,
                    ) {
                      if (mounted) {
                        context.go('/');
                      }
                    });
                  },
                  onBack: () {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  currentPage: 2,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
