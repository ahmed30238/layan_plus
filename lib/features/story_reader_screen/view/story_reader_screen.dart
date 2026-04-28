// lib/features/story_reader_screen/view/story_reader_screen.dart

import 'dart:ui';

import 'package:flutter/material.dart' hide Page;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/services/protected_image_loader.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/utils/screen_capture_manager.dart';
import 'package:layan_plus/core/widgets/subscription_required_screen.dart';
import 'package:layan_plus/features/stories/models/get_stories_retrieve/get_stories_retrieve_model.dart';
import 'package:layan_plus/features/stories/view_model/audio_cubit.dart';
import 'package:layan_plus/features/stories/view_model/stories_cubit.dart';
import 'package:layan_plus/features/story_reader_screen/quiz_overlay/view/quiz_overlay.dart';
import 'package:layan_plus/features/story_reader_screen/view/story_page_widget.dart';
import 'package:layan_plus/features/story_reader_screen/view_model/story_reader_cubit.dart';

class StoryReaderScreen extends StatefulWidget {
  final String storyId;
  final GetStoriesRetrieveModel? storyModel;

  const StoryReaderScreen({super.key, required this.storyId, this.storyModel});

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen> {
  late final PageController _pageController;
  late final StoryReaderCubit _storyReaderCubit;
  AppLocalizations? _loc;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _storyReaderCubit = StoryReaderCubit(
      storyId: widget.storyId,
      audioCubit: context.read<AudioCubit>(),
      storiesCubit: context.read<StoriesCubit>(),
    );

    ScreenCaptureService.disableCapture();

    _storyReaderCubit.initialize().then((_) {
      if (!mounted) return;
      if (_storyReaderCubit.state.status == StoryReaderStatus.ready) {
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) _storyReaderCubit.showQuiz();
        });
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _storyReaderCubit.close();
    ScreenCaptureService.enableCapture();
    super.dispose();
  }

  void _navigateToSubscription() => context.push('/subscription-plan');

  // ─────────────────────────────────────────────────────────────────────────
  // Root build
  // ─────────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    _loc = AppLocalizations.of(context);

    return BlocProvider.value(
      value: _storyReaderCubit,
      child: BlocConsumer<StoryReaderCubit, StoryReaderState>(
        // ── Drive the PageController for programmatic page changes ──────────
        // (audio auto-advance, seek, nav buttons).
        // When the USER swipes the PageView, onPageChanged fires first and
        // updates cubit state. The BlocListener then fires but the controller
        // is already at the right page → animateToPage is skipped by the guard.
        listenWhen: (prev, curr) =>
        prev.currentPageIndex != curr.currentPageIndex,
        listener: (context, state) {
          if (!_pageController.hasClients) return;
          final currentControllerPage =
              _pageController.page?.round() ?? state.currentPageIndex;
          if (currentControllerPage != state.currentPageIndex) {
            _pageController.animateToPage(
              state.currentPageIndex,
              duration: const Duration(milliseconds: 380),
              curve: Curves.easeInOut,
            );
          }
        },
        // ── Skip rebuilds that are purely audio-position ticks ────────────
        // The audio footer has its own StreamBuilder for high-frequency updates.
        buildWhen: (prev, curr) =>
        prev.status != curr.status ||
            prev.currentPageIndex != curr.currentPageIndex ||
            prev.totalPages != curr.totalPages ||
            prev.isPlaying != curr.isPlaying ||
            prev.lockedPages != curr.lockedPages ||
            prev.showQuiz != curr.showQuiz ||
            prev.preloadedCount != curr.preloadedCount ||
            prev.totalImagesToPreload != curr.totalImagesToPreload,
        builder: (context, state) {
          final loc = _loc;
          final storyModel = widget.storyModel;
          final storyTitle =
              storyModel?.title?.ar ?? (loc?.story ?? 'Story');
          final audioUrl = storyModel?.accentAudioFiles?.arEg?.url;
          final audioCubit = context.read<AudioCubit>();
          final direction = storyModel?.direction ?? 'ltr';
          final isRtl = direction == 'rtl';

          if (state.status == StoryReaderStatus.subscriptionRequired) {
            return SubscriptionRequiredScreen(
              storyTitle: storyTitle,
              onSubscribePressed: _navigateToSubscription,
              onGoBackPressed: () => context.pop(),
            );
          }

          return Directionality(
            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
            child: Scaffold(
              backgroundColor: AppColors.storyBackground,
              body: SafeArea(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        // ── Top bar ─────────────────────────────────────────
                        _TopBar(
                          storyTitle: storyTitle,
                          state: state,
                          loc: loc,
                          onBack: () => context.pop(),
                        ),

                        // ── Page area ───────────────────────────────────────
                        Expanded(
                          child: Padding(
                            padding:
                            const EdgeInsets.fromLTRB(12, 0, 12, 8),
                            child:
                            state.status == StoryReaderStatus.loading
                                ? _LoadingScreen(state: state, loc: loc)
                                : _buildPageView(state),
                          ),
                        ),

                        // ── Audio footer ────────────────────────────────────
                        // Isolated widget: its StreamBuilder updates position
                        // and progress without triggering a PageView rebuild.
                        _AudioFooter(
                          audioCubit: audioCubit,
                          audioUrl: audioUrl,
                          state: state,
                          cubit: _storyReaderCubit,
                          loc: loc,
                        ),

                        // ── Reading progress bar ────────────────────────────
                        _ReadingProgressBar(state: state, loc: loc),
                      ],
                    ),

                    // ── Quiz overlay ────────────────────────────────────────
                    if (state.showQuiz)
                      QuizOverlay(
                        onDismiss: () => _storyReaderCubit.hideQuiz(),
                        question: loc?.whyDidProphetGoToCave ??
                            'Why did the Prophet go to Hira Cave?',
                        options: [
                          loc?.forSleepingAndResting ??
                              'For sleeping and rest',
                          loc?.forContemplationAndPrayer ??
                              'For contemplation and prayer',
                          loc?.toHideFromRain ?? 'To hide from the rain',
                        ],
                        correctAnswerIndex: 1,
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Single-page PageView
  // ─────────────────────────────────────────────────────────────────────────

  Widget _buildPageView(StoryReaderState state) {
    if (state.spreads.isEmpty) return const SizedBox.expand();

    return Stack(
      children: [
        // RepaintBoundary isolates the PageView so overlay repaints (quiz,
        // blur effects) never invalidate the page content.
        RepaintBoundary(
          child: PageView.builder(
            controller: _pageController,
            // BouncingScrollPhysics gives a premium, spring-like feel.
            physics: const BouncingScrollPhysics(),
            // Keeps ±1 pages in the widget tree so they're rendered before
            // the user swipes to them (zero-latency page transitions).
            allowImplicitScrolling: true,
            onPageChanged: (pageIndex) {
              _storyReaderCubit.onUserNavigatedToPage(pageIndex);
              _preloadAdjacentPages(pageIndex, state);
            },
            itemCount: state.totalPages,
            itemBuilder: (context, pageIndex) =>
                _buildSinglePage(pageIndex, state),
          ),
        ),

        // ── Previous-page button ────────────────────────────────────────────
        Positioned(
          left: 4.w,
          top: 0,
          bottom: 0,
          child: Center(
            child: _NavButton(
              icon: Icons.chevron_left_rounded,
              enabled: state.hasPreviousPage,
              onTap: _storyReaderCubit.goToPreviousPage,
            ),
          ),
        ),

        // ── Next-page button ────────────────────────────────────────────────
        Positioned(
          right: 4.w,
          top: 0,
          bottom: 0,
          child: Center(
            child: _NavButton(
              icon: Icons.chevron_right_rounded,
              enabled: state.hasNextPage,
              onTap: _storyReaderCubit.goToNextPage,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSinglePage(int pageIndex, StoryReaderState state) {
    final spreadIndex = pageIndex ~/ 2;
    if (spreadIndex >= state.spreads.length) return const SizedBox.expand();

    final spread = state.spreads[spreadIndex];
    // Even index → left page (imageUrl1); odd index → right page (imageUrl2).
    final imageUrl =
    pageIndex.isEven ? spread.imageUrl1 : spread.imageUrl2;
    final isLocked = state.isPageLocked(pageIndex);

    if (pageIndex == 0) {
      // Cover page — always unlocked, uses imageUrl1 of the first spread.
      return _CoverPage(imageUrl: spread.imageUrl1);
    }

    return StoryPageWidget(
      imageUrl: imageUrl,
      isLocked: isLocked,
      onLockedPressed: _navigateToSubscription,
    );
  }

  /// Proactively loads the images for the spread before and after the
  /// current one. PageView's allowImplicitScrolling handles ±1 widget
  /// build; this ensures the *images* are in cache before that.
  void _preloadAdjacentPages(int currentPageIndex, StoryReaderState state) {
    final loader = ProtectedImageLoader();
    final spreads = state.spreads;

    void loadSpread(int spreadIdx) {
      if (spreadIdx < 0 || spreadIdx >= spreads.length) return;
      final s = spreads[spreadIdx];
      loader.loadImage(s.imageUrl1).ignore();
      if (s.imageUrl2.isNotEmpty && s.imageUrl2 != s.imageUrl1) {
        loader.loadImage(s.imageUrl2).ignore();
      }
    }

    final currentSpread = currentPageIndex ~/ 2;
    loadSpread(currentSpread + 1); // next spread
    loadSpread(currentSpread - 1); // previous spread
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Top bar
// ─────────────────────────────────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  final String storyTitle;
  final StoryReaderState state;
  final AppLocalizations? loc;
  final VoidCallback onBack;

  const _TopBar({
    required this.storyTitle,
    required this.state,
    required this.loc,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: onBack,
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: AppColors.white,
                size: 18.sp,
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              storyTitle,
              style: MainTextStyle.boldTextStyle(
                fontSize: 18,
                color: AppColors.white,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            padding:
            EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              state.totalPages == 0
                  ? '0 / 0'
                  : '${state.currentPageIndex + 1} / ${state.totalPages}',
              style: MainTextStyle.mediumTextStyle(
                fontSize: 13,
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Loading screen
// ─────────────────────────────────────────────────────────────────────────────

class _LoadingScreen extends StatelessWidget {
  final StoryReaderState state;
  final AppLocalizations? loc;

  const _LoadingScreen({required this.state, required this.loc});

  @override
  Widget build(BuildContext context) {
    final total = state.totalImagesToPreload;
    final loaded = state.preloadedCount;
    final progress = total > 0 ? loaded / total : null;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 80.w,
                height: 80.w,
                child: CircularProgressIndicator(
                  value: progress,
                  color: AppColors.storyGold,
                  strokeWidth: 5,
                  backgroundColor:
                  AppColors.white.withValues(alpha: 0.15),
                ),
              ),
              Icon(
                Icons.menu_book_rounded,
                size: 34.sp,
                color: AppColors.storyGold,
              ),
            ],
          ),
          SizedBox(height: 24.h),
          Text(
            total > 0 ? '$loaded / $total' : '',
            style: MainTextStyle.boldTextStyle(
              fontSize: 18,
              color: AppColors.white,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'جاري تحميل القصة…',
            style: MainTextStyle.regularTextStyle(
              fontSize: 14,
              color: AppColors.white.withValues(alpha: 0.65),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Cover page
// ─────────────────────────────────────────────────────────────────────────────

class _CoverPage extends StatelessWidget {
  final String imageUrl;
  const _CoverPage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.storyCream, AppColors.storyCreamLight],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: LazyLoadedImage(
              imageUrl: imageUrl,
              placeholderColor: AppColors.storyBeige,
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Nav button
// ─────────────────────────────────────────────────────────────────────────────

class _NavButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _NavButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: enabled ? 1.0 : 0.0,
        child: Container(
          width: 34.w,
          height: 60.h,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: AppColors.white.withValues(alpha: 0.15),
            ),
          ),
          child: Icon(
            icon,
            size: 22.sp,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Reading progress bar
// ─────────────────────────────────────────────────────────────────────────────

class _ReadingProgressBar extends StatelessWidget {
  final StoryReaderState state;
  final AppLocalizations? loc;

  const _ReadingProgressBar({required this.state, required this.loc});

  @override
  Widget build(BuildContext context) {
    final progress = state.totalPages == 0
        ? 0.0
        : ((state.currentPageIndex + 1) / state.totalPages)
        .clamp(0.0, 1.0);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: AppColors.white.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation<Color>(
                AppColors.storyOrangeLight,
              ),
              minHeight: 6,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            state.currentPageIndex == state.totalPages - 1
                ? (loc?.storyEnded ?? 'Story ended!')
                : (loc?.swipeToFlip ?? 'Swipe to flip page'),
            style: MainTextStyle.regularTextStyle(
              fontSize: 12,
              color: AppColors.white.withValues(alpha: 0.65),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Audio Footer
//
// Isolated as a separate StatelessWidget so its internal StreamBuilder
// (which fires ~30× per second during playback) never causes the PageView
// or the rest of the screen to rebuild.
//
// High-frequency updates (position text, slider thumb) live inside the
// StreamBuilder. Low-frequency updates (isPlaying toggle, total duration)
// come from the cubit state passed in from the parent BlocConsumer.
// ─────────────────────────────────────────────────────────────────────────────

class _AudioFooter extends StatelessWidget {
  final AudioCubit audioCubit;
  final String? audioUrl;
  final StoryReaderState state;
  final StoryReaderCubit cubit;
  final AppLocalizations? loc;

  const _AudioFooter({
    required this.audioCubit,
    required this.audioUrl,
    required this.state,
    required this.cubit,
    required this.loc,
  });

  @override
  Widget build(BuildContext context) {
    final isReadAloudEnabled = audioUrl != null && audioUrl!.isNotEmpty;
    final isPlaying = state.isPlaying;

    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding:
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(28.r),
              border: Border.all(
                color: AppColors.white.withValues(alpha: 0.1),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Controls row ────────────────────────────────────────────
                Row(
                  children: [
                    if (isReadAloudEnabled) ...[
                      Text(
                        loc?.readAloud ?? 'Read to Me',
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 12,
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      // Read-aloud toggle switch
                      GestureDetector(
                        onTap: () => cubit.toggleReadAloud(),
                        child: Container(
                          width: 40.w,
                          height: 22.h,
                          decoration: BoxDecoration(
                            color: isPlaying
                                ? AppColors.storyGold
                                : AppColors.white.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(11.r),
                          ),
                          child: AnimatedAlign(
                            duration: const Duration(milliseconds: 200),
                            alignment: isPlaying
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            child: Container(
                              width: 18.w,
                              height: 18.h,
                              margin: EdgeInsets.symmetric(
                                horizontal: 2.w,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(9.r),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                    const Spacer(),
                    _PlaybackControls(
                      isPlaying: isPlaying,
                      onPrevious: cubit.goToPreviousSpread,
                      onPlayPause: isReadAloudEnabled
                          ? cubit.togglePlayPause
                          : null,
                      onNext: cubit.goToNextSpread,
                      onSeekBackward: isReadAloudEnabled
                          ? () => cubit.seekBackward()
                          : null,
                      onSeekForward: isReadAloudEnabled
                          ? () => cubit.seekForward()
                          : null,
                    ),
                  ],
                ),

                SizedBox(height: 14.h),

                // ── Seek row: StreamBuilder so only this row updates on tick ─
                StreamBuilder<Duration>(
                  stream: audioCubit.player.positionStream,
                  builder: (context, snapshot) {
                    final position = snapshot.data ?? Duration.zero;
                    final totalMs =
                        state.totalAudioDuration.inMilliseconds;
                    final progress = totalMs > 0
                        ? (position.inMilliseconds / totalMs).clamp(
                        0.0, 1.0)
                        : 0.0;

                    return Row(
                      children: [
                        SizedBox(
                          width: 42.w,
                          child: Text(
                            _formatDuration(position),
                            style: MainTextStyle.regularTextStyle(
                              fontSize: 11,
                              color: AppColors.white
                                  .withValues(alpha: 0.55),
                            ),
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: _ProgressBar(
                            progress: progress,
                            onChanged: isReadAloudEnabled
                                ? (value) {
                              final newPos = Duration(
                                milliseconds: (totalMs * value)
                                    .round(),
                              );
                              audioCubit.seek(newPos);
                              cubit.updatePageFromPosition(
                                newPos.inMilliseconds / 1000.0,
                              );
                            }
                                : null,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        SizedBox(
                          width: 42.w,
                          child: Text(
                            _formatDuration(state.totalAudioDuration),
                            textAlign: TextAlign.end,
                            style: MainTextStyle.regularTextStyle(
                              fontSize: 11,
                              color: AppColors.white
                                  .withValues(alpha: 0.55),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Progress bar (audio seek slider)
// ─────────────────────────────────────────────────────────────────────────────

class _ProgressBar extends StatelessWidget {
  final double progress;
  final ValueChanged<double>? onChanged;

  const _ProgressBar({required this.progress, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // Track background
          Container(
            height: 4.h,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          // Filled track
          FractionallySizedBox(
            widthFactor: progress.clamp(0.0, 1.0),
            alignment: Alignment.centerLeft,
            child: Container(
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.storyGold,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          // Invisible Slider handles touch input
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 4.h,
              thumbShape:
              RoundSliderThumbShape(enabledThumbRadius: 6.r),
              overlayShape:
              RoundSliderOverlayShape(overlayRadius: 12.r),
              activeTrackColor: AppColors.transparent,
              inactiveTrackColor: AppColors.transparent,
              thumbColor: const Color(0xFFFACC15),
              overlayColor:
              const Color(0xFFFACC15).withValues(alpha: 0.2),
            ),
            child: Slider(
              value: progress.clamp(0.0, 1.0),
              onChanged: onChanged,
              min: 0,
              max: 1,
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Playback controls
// ─────────────────────────────────────────────────────────────────────────────

class _PlaybackControls extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onPrevious;
  final VoidCallback? onPlayPause;
  final VoidCallback onNext;
  final VoidCallback? onSeekBackward;
  final VoidCallback? onSeekForward;

  const _PlaybackControls({
    required this.isPlaying,
    required this.onPrevious,
    this.onPlayPause,
    required this.onNext,
    this.onSeekBackward,
    this.onSeekForward,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasAudio =
        onSeekBackward != null && onSeekForward != null;

    return RepaintBoundary(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasAudio) ...[
            _SeekButton(
              icon: Icons.replay_10_rounded,
              label: '-10',
              onTap: onSeekBackward!,
            ),
            SizedBox(width: 8.w),
          ],
          GestureDetector(
            onTap: onPrevious,
            child: Icon(
              Icons.skip_previous_rounded,
              size: 22.sp,
              color: AppColors.white.withValues(alpha: 0.7),
            ),
          ),
          SizedBox(width: 10.w),
          GestureDetector(
            onTap: onPlayPause,
            child: Container(
              width: 42.w,
              height: 42.h,
              decoration: BoxDecoration(
                color: onPlayPause != null
                    ? const Color(0xFFFACC15)
                    : AppColors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(21.r),
                boxShadow: onPlayPause != null
                    ? [
                  BoxShadow(
                    color: const Color(0xFFFACC15)
                        .withValues(alpha: 0.35),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
                    : null,
              ),
              child: Icon(
                isPlaying
                    ? Icons.stop_rounded
                    : Icons.play_arrow_rounded,
                size: 24.sp,
                color: onPlayPause != null
                    ? AppColors.textDark
                    : AppColors.white.withValues(alpha: 0.5),
              ),
            ),
          ),
          SizedBox(width: 10.w),
          GestureDetector(
            onTap: onNext,
            child: Icon(
              Icons.skip_next_rounded,
              size: 22.sp,
              color: AppColors.white.withValues(alpha: 0.7),
            ),
          ),
          if (hasAudio) ...[
            SizedBox(width: 8.w),
            _SeekButton(
              icon: Icons.forward_10_rounded,
              label: '+10',
              onTap: onSeekForward!,
            ),
          ],
        ],
      ),
    );
  }
}

class _SeekButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final String label;

  const _SeekButton({
    required this.icon,
    required this.onTap,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16.sp,
              color: AppColors.white.withValues(alpha: 0.8),
            ),
            SizedBox(width: 2.w),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                color: AppColors.white.withValues(alpha: 0.8),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}