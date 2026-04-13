import 'dart:ui';

import 'package:flutter/material.dart' hide Page;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_realistic_flipbook/flutter_realistic_flipbook.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/utils/screen_capture_manager.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/widgets/subscription_required_screen.dart';
import 'package:layan_plus/features/stories/models/get_stories_retrieve/get_stories_retrieve_model.dart';
import 'package:layan_plus/features/stories/view_model/audio_cubit.dart';
import 'package:layan_plus/features/stories/view_model/stories_cubit.dart';
import 'package:layan_plus/features/story_reader_screen/view_model/story_reader_cubit.dart';
import 'package:layan_plus/features/story_reader_screen/view/story_page_widget.dart';
import 'package:layan_plus/features/story_reader_screen/quiz_overlay/view/quiz_overlay.dart';

class StoryReaderScreen extends StatefulWidget {
  final String storyId;
  final GetStoriesRetrieveModel? storyModel;

  const StoryReaderScreen({super.key, required this.storyId, this.storyModel});

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen> {
  late final FlipbookController _flipbookController;
  late final StoryReaderCubit _storyReaderCubit;
  AppLocalizations? _loc;

  @override
  void initState() {
    super.initState();
    _flipbookController = FlipbookController();
    _storyReaderCubit = StoryReaderCubit(
      storyId: widget.storyId,
      audioCubit: context.read<AudioCubit>(),
      storiesCubit: context.read<StoriesCubit>(),
    );

    ScreenCaptureService.disableCapture();
    
    _storyReaderCubit.initialize().then((_) {
      if (_storyReaderCubit.state.status == StoryReaderStatus.ready) {
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) _storyReaderCubit.showQuiz();
        });
      }
    });
  }

  @override
  void dispose() {
    _storyReaderCubit.close();
    ScreenCaptureService.enableCapture();
    super.dispose();
  }

  void _navigateToSubscription() {
    context.push('/subscription-plan');
  }

  @override
  Widget build(BuildContext context) {
    _loc = AppLocalizations.of(context);
    return BlocProvider.value(
      value: _storyReaderCubit,
      child: BlocBuilder<StoryReaderCubit, StoryReaderState>(
        builder: (context, state) {
          final loc = _loc;
          final storyModel = widget.storyModel;
          final storyTitle = storyModel?.title?.ar ?? (loc?.story ?? 'Story');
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
                child: StreamBuilder<Duration>(
                  stream: audioCubit.player.onPositionChanged,
                  builder: (context, snapshot) {
                    final position = snapshot.data ?? Duration.zero;
                    return Stack(
                      children: [
                        Column(
                          children: [
                            _buildTopBar(context, storyTitle, state, loc),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                                child: state.status == StoryReaderStatus.loading
                                    ? Center(
                                        child: CircularProgressIndicator(
                                          color: AppColors.storyGold,
                                        ),
                                      )
                                    : _buildFlipbook(state),
                              ),
                            ),
                            _buildAudioFooter(position, audioCubit, audioUrl, state, loc),
                            _buildProgressBar(state, loc),
                          ],
                        ),
                        if (state.showQuiz)
                          QuizOverlay(
                            onDismiss: () => _storyReaderCubit.hideQuiz(),
                            question: loc?.whyDidProphetGoToCave ?? 'Why did the Prophet go to Hira Cave?',
                            options: [
                              loc?.forSleepingAndResting ?? 'For sleeping and rest',
                              loc?.forContemplationAndPrayer ?? 'For contemplation and prayer',
                              loc?.toHideFromRain ?? 'To hide from the rain',
                            ],
                            correctAnswerIndex: 1,
                          ),
                      ],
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

  Widget _buildFlipbook(StoryReaderState state) {
    final pages = state.pages;
    
    final flipbookPages = pages.asMap().entries.map((entry) {
      final index = entry.key;
      final isLocked = state.isPageLocked(index);
      return FlipbookPage(
        widgetBuilder: (context) => StoryPageWidget(
          page: pages[index],
          isLocked: isLocked,
          onLockedPressed: _navigateToSubscription,
        ),
        headerText: '${index + 1}',
        footerText: '${pages.length}',
      );
    }).toList();

    return RealisticFlipbook(
      controller: _flipbookController,
      pages: flipbookPages,
      nPolygons: 14,
      perspective: 2200,
      ambient: 0.72,
      gloss: 0.25,
      flipDuration: const Duration(milliseconds: 800),
      tapToFlip: true,
      dragToFlip: true,
      bookTopInsetRatio: 0.05,
      bookBottomInsetRatio: 0.05,
      bookSideInsetRatio: 0.03,
      startPage: state.currentPage,
      onFlipRightStart: (pageIndex) {
        _storyReaderCubit.goToPage(pageIndex);
        _storyReaderCubit.checkPageAccess(pageIndex);
      },
      onFlipLeftStart: (pageIndex) {
        _storyReaderCubit.goToPage(pageIndex);
        _storyReaderCubit.checkPageAccess(pageIndex);
      },
    );
  }

  Widget _buildTopBar(BuildContext context, String storyTitle, StoryReaderState state, AppLocalizations? loc) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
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
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              state.totalPages == 0 ? '0 / 0' : '${state.currentPage + 1} / ${state.totalPages}',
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

  Widget _buildAudioFooter(Duration position, AudioCubit audioCubit, String? audioUrl, StoryReaderState state, AppLocalizations? loc) {
    final isReadAloudEnabled = audioUrl != null && audioUrl.isNotEmpty;
    final audioState = audioCubit.state;
    final isPlaying = audioState.isPlaying;
    final progress = audioState.duration.inMilliseconds > 0
        ? audioState.position.inMilliseconds / audioState.duration.inMilliseconds
        : 0.0;

    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(28.r),
              border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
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
                      GestureDetector(
                        onTap: () => _storyReaderCubit.toggleReadAloud(),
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
                                ? Alignment.centerLeft 
                                : Alignment.centerRight,
                            child: Container(
                              width: 18.w,
                              height: 18.h,
                              margin: EdgeInsets.symmetric(horizontal: 2.w),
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
                      onPrevious: () => _storyReaderCubit.goToPreviousPage(),
                      onPlayPause: isReadAloudEnabled ? () => _storyReaderCubit.toggleReadAloud() : null,
                      onNext: () => _storyReaderCubit.goToNextPage(),
                    ),
                  ],
                ),
                SizedBox(height: 14.h),
                Row(
                  children: [
                    SizedBox(
                      width: 42.w,
                      child: Text(
                        _formatDuration(position),
                        style: MainTextStyle.regularTextStyle(
                          fontSize: 11,
                          color: AppColors.white.withValues(alpha: 0.55),
                        ),
                      ),
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: _ProgressBar(
                        progress: progress,
                        onChanged: isReadAloudEnabled ? (value) {
                          audioCubit.seekToPercent(value);
                        } : null,
                      ),
                    ),
                    SizedBox(width: 6.w),
                    SizedBox(
                      width: 42.w,
                      child: Text(
                        _formatDuration(audioState.duration),
                        textAlign: TextAlign.end,
                        style: MainTextStyle.regularTextStyle(
                          fontSize: 11,
                          color: AppColors.white.withValues(alpha: 0.55),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  Widget _buildProgressBar(StoryReaderState state, AppLocalizations? loc) {
    final progress = state.totalPages == 0 
        ? 0.0 
        : ((state.currentPage + 1) / state.totalPages).clamp(0.0, 1.0);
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
            state.currentPage == state.totalPages - 1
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
          Container(
            height: 4.h,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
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
          SliderTheme(
            data: SliderThemeData(
              trackHeight: 4.h,
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6.r),
              overlayShape: RoundSliderOverlayShape(overlayRadius: 12.r),
              activeTrackColor: AppColors.transparent,
              inactiveTrackColor: AppColors.transparent,
              thumbColor: const Color(0xFFFACC15),
              overlayColor: const Color(0xFFFACC15).withValues(alpha: 0.2),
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

class _PlaybackControls extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onPrevious;
  final VoidCallback? onPlayPause;
  final VoidCallback onNext;

  const _PlaybackControls({
    required this.isPlaying,
    required this.onPrevious,
    this.onPlayPause,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Row(
        children: [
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
                          color: const Color(0xFFFACC15).withValues(alpha: 0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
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
        ],
      ),
    );
  }
}