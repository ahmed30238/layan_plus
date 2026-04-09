import 'dart:ui';
import 'package:flutter/material.dart' hide Page;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/features/stories/models/get_stories_retrieve/get_stories_retrieve_model.dart';
import 'package:layan_plus/features/stories/view_model/audio_cubit.dart';
import 'package:layan_plus/features/stories/view_model/stories_cubit.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import '../quiz_overlay/view/quiz_overlay.dart';

// ---------------------------------------------------------------------------
// Story Reader Screen
// ---------------------------------------------------------------------------

class StoryReaderScreen extends StatefulWidget {
  final String storyId;
  final GetStoriesRetrieveModel? storyModel;

  const StoryReaderScreen({super.key, required this.storyId, this.storyModel});

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen>
    with TickerProviderStateMixin {
  // ── State ──────────────────────────────────────────────────────────────────
  bool _showQuiz = false;
  int _currentSpreadIndex = 0; // index into _spreads list
  late PageController _pageController;

  // A "spread" is either a cover (1 page) or two pages side-by-side.
  // We build this list once from the pages returned by the API.
  List<_Spread> _spreads = [];

  // Tracks which audio position we last used to decide a page-turn, to avoid
  // repeated triggers for the same position tick.
  double _lastAutoTurnPosition = -1;

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _pageController = PageController();

    final storiesCubit = context.read<StoriesCubit>();
    if (storiesCubit.storiesRetrieveModel == null) {
      storiesCubit.getStoriesRetrieve(storyId: widget.storyId);
    }

    _buildSpreads();

    // Show quiz after a short reading warm-up
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) _showQuizOverlay();
    });

    // Initialize audio listeners
    context.read<AudioCubit>().initialize();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // ── Spread building ────────────────────────────────────────────────────────

  void _buildSpreads() {
    final pages = _validPages;
    if (pages.isEmpty) return;

    final spreads = <_Spread>[];

    // Each page is shown individually (one image per screen)
    for (int i = 0; i < pages.length; i++) {
      spreads.add(_Spread.single(pages[i]));
    }

    setState(() {
      _spreads = spreads;
    });
  }

  List<Page> get _validPages {
    final all = widget.storyModel?.pages ?? [];
    // Filter out pages that have no image URL
    return all
        .where((p) => p.images?.ar != null && p.images!.ar!.isNotEmpty)
        .toList()
      ..sort((a, b) => (a.pageNumber ?? 0).compareTo(b.pageNumber ?? 0));
  }

  // ── Audio-driven auto page turn ────────────────────────────────────────────

  /// Called on every AudioState rebuild. Checks whether the current audio
  /// position has crossed an audio_end boundary and advances the spread.
  void _handleAutoPageTurn(AudioState audioState) {
    if (!audioState.isPlaying) return;

    final positionSec = audioState.position.inMilliseconds / 1000.0;

    // Avoid double-triggering for the same second
    if ((positionSec - _lastAutoTurnPosition).abs() < 0.1) return;

    // Find which page's window the current position falls into
    final pages = _validPages;
    for (int i = 0; i < pages.length; i++) {
      final timing = pages[i].accentTimings?.arEg;
      if (timing == null) continue;
      final start = timing.audioStart ?? 0.0;
      final end = timing.audioEnd ?? 0.0;
      if (end <= 0) continue;

      if (positionSec >= start && positionSec < end) {
        // Determine which spread this page belongs to
        final spreadIdx = _spreadIndexForPageIndex(i, pages.length);
        if (spreadIdx != _currentSpreadIndex && spreadIdx < _spreads.length) {
          _lastAutoTurnPosition = positionSec;
          _animateToSpread(spreadIdx);
        }
        break;
      }
    }
  }

  int _spreadIndexForPageIndex(int pageIndex, int totalPages) {
    if (pageIndex == 0) return 0; // cover
    // Pages after cover are paired: pages[1..2] → spread 1, pages[3..4] → spread 2, …
    return ((pageIndex - 1) ~/ 2) + 1;
  }

  void _animateToSpread(int index) {
    if (!mounted) return;
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  // ── Navigation ─────────────────────────────────────────────────────────────

  void _goToNextSpread() {
    if (_currentSpreadIndex < _spreads.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToPreviousSpread() {
    if (_currentSpreadIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onPageChanged(int index) {
    setState(() => _currentSpreadIndex = index);
  }

  // ── Audio controls ─────────────────────────────────────────────────────────

  void _togglePlayPause() {
    final audioCubit = context.read<AudioCubit>();
    final audioState = audioCubit.state;
    final audioUrl = widget.storyModel?.accentAudioFiles?.arEg?.url;

    if (audioState.isPlaying) {
      audioCubit.pause();
    } else if (audioState.isPaused) {
      audioCubit.resume();
    } else if (audioUrl != null) {
      audioCubit.play(audioUrl);
    }
  }

  // ── Quiz ───────────────────────────────────────────────────────────────────

  void _showQuizOverlay() => setState(() => _showQuiz = true);

  void _hideQuizOverlay() => setState(() => _showQuiz = false);

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final storyModel = widget.storyModel;
    final storyTitle = storyModel?.title?.ar ?? 'القصة';
    final audioUrl = storyModel?.accentAudioFiles?.arEg?.url;
    final audioCubit = context.read<AudioCubit>();
    final direction = storyModel?.direction ?? 'ltr';
    final isRtl = direction == 'rtl';

    return Directionality(
      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF0D0D0D),
        body: BlocConsumer<AudioCubit, AudioState>(
          listener: (context, audioState) {
            _handleAutoPageTurn(audioState);
          },
          builder: (context, audioState) {
            return Stack(
              children: [
                // ── Full-screen book area ──────────────────────────────────
                Column(
                  children: [
                    SafeArea(
                      bottom: false,
                      child: GlassHeader(
                        storyTitle: storyTitle,
                        currentPage: _currentSpreadIndex,
                        totalSpreads: _spreads.length,
                        onSettingsPressed: () {},
                        onLogoutPressed: () => context.pop(),
                      ),
                    ),
                    Expanded(
                      child: _spreads.isEmpty
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFFFACC15),
                              ),
                            )
                          : _BookPageView(
                              spreads: _spreads,
                              controller: _pageController,
                              onPageChanged: _onPageChanged,
                              isRtl: isRtl,
                            ),
                    ),
                    SafeArea(
                      top: false,
                      child: GlassFooter(
                        isPlaying: audioState.isPlaying,
                        progress: audioCubit.progress,
                        currentTime: audioCubit.formatDuration(
                          audioState.position,
                        ),
                        totalTime: audioCubit.formatDuration(
                          audioState.duration,
                        ),
                        onPlayPausePressed: _togglePlayPause,
                        onProgressChanged: (value) {
                          if (audioState.duration.inSeconds > 0) {
                            audioCubit.seekToPercent(value);
                          }
                        },
                        onNextPressed: _goToNextSpread,
                        onPreviousPressed: _goToPreviousSpread,
                        isReadAloudEnabled:
                            audioUrl != null && audioUrl.isNotEmpty,
                        onReadAloudToggled: (enabled) {
                          if (enabled && audioUrl != null) {
                            audioCubit.play(audioUrl);
                          } else {
                            audioCubit.pause();
                          }
                        },
                        currentSpread: _currentSpreadIndex,
                        totalSpreads: _spreads.length,
                      ),
                    ),
                  ],
                ),

                // ── Quiz overlay ───────────────────────────────────────────
                if (_showQuiz)
                  QuizOverlay(
                    onDismiss: _hideQuizOverlay,
                    question: 'لماذا ذهب النبي ﷺ إلى غار حراء؟',
                    options: [
                      'للنوم والراحة',
                      'للتفكر والدعاء',
                      'للاختباء من المطر',
                    ],
                    correctAnswerIndex: 1,
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Spread data model
// ---------------------------------------------------------------------------

enum _SpreadType { single }

class _Spread {
  final _SpreadType type;
  final Page? single;

  const _Spread._({required this.type, this.single});

  factory _Spread.single(Page page) =>
      _Spread._(type: _SpreadType.single, single: page);
}

// ---------------------------------------------------------------------------
// Book PageView  (horizontal flip with page-curl shadow illusion)
// ---------------------------------------------------------------------------

class _BookPageView extends StatelessWidget {
  final List<_Spread> spreads;
  final PageController controller;
  final ValueChanged<int> onPageChanged;
  final bool isRtl;

  const _BookPageView({
    required this.spreads,
    required this.controller,
    required this.onPageChanged,
    required this.isRtl,
  });

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      onPageChanged: onPageChanged,
      // RTL books flip right-to-left naturally by reversing scroll direction
      reverse: isRtl,
      itemCount: spreads.length,
      itemBuilder: (context, index) {
        final spread = spreads[index];

        if (spread.type == _SpreadType.single) {
          return _SinglePageWidget(
            page: spread.single!,
            pageIndex: index,
            totalPages: spreads.length,
          );
        }

        return _SinglePageWidget(
          page: spread.single!,
          pageIndex: index,
          totalPages: spreads.length,
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Single page widget (one image per screen)
// ---------------------------------------------------------------------------

class _SinglePageWidget extends StatelessWidget {
  final Page page;
  final int pageIndex;
  final int totalPages;

  const _SinglePageWidget({
    required this.page,
    required this.pageIndex,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = page.images?.ar ?? '';
    final text = page.text?.ar ?? '';
    final isCover = pageIndex == 0;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: AspectRatio(
                aspectRatio: 3 / 4,
                child: _BookPage(
                  imageUrl: imageUrl,
                  pageNumber: page.pageNumber ?? (pageIndex + 1),
                  isCover: isCover,
                  isLeft: false,
                ),
              ),
            ),
          ),
          if (text.isNotEmpty)
            Container(
              padding: EdgeInsets.only(
                top: ResponsiveHelper.getResponsiveValue(context, mobile: 16, tablet: 24).h,
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: ResponsiveHelper.getResponsiveValue(context, mobile: 16, tablet: 20).sp,
                  height: 1.6,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Single book page widget
// ---------------------------------------------------------------------------

class _BookPage extends StatelessWidget {
  final String imageUrl;
  final int pageNumber;
  final bool isCover;
  final bool isLeft;

  const _BookPage({
    required this.imageUrl,
    required this.pageNumber,
    required this.isCover,
    required this.isLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(isLeft || isCover ? 8.r : 2.r),
          bottomLeft: Radius.circular(isLeft || isCover ? 8.r : 2.r),
          topRight: Radius.circular(!isLeft || isCover ? 8.r : 2.r),
          bottomRight: Radius.circular(!isLeft || isCover ? 8.r : 2.r),
        ),
        boxShadow: [
          // Outer shadow
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.6),
            blurRadius: isCover ? 30 : 15,
            offset: Offset(isLeft ? -4 : 4, 8),
          ),
          // Inner page glow / depth
          if (!isCover)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: Offset(isLeft ? 4 : -4, 0),
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(isLeft || isCover ? 8.r : 2.r),
          bottomLeft: Radius.circular(isLeft || isCover ? 8.r : 2.r),
          topRight: Radius.circular(!isLeft || isCover ? 8.r : 2.r),
          bottomRight: Radius.circular(!isLeft || isCover ? 8.r : 2.r),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Page image
            imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return _PageSkeleton();
                    },
                    errorBuilder: (context, error, stackTrace) =>
                        _PageSkeleton(),
                  )
                : _PageSkeleton(),

            // Spine-side gradient for depth illusion
            if (!isCover)
              Positioned.fill(child: _SpineGradient(isLeft: isLeft)),

            // Page number badge
            Positioned(
              bottom: 10.h,
              left: isLeft ? null : 12.w,
              right: isLeft ? 12.w : null,
              child: _PageNumberBadge(pageNumber: pageNumber),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Spine gradient  (gives the book a curved, 3-D feel)
// ---------------------------------------------------------------------------

class _SpineGradient extends StatelessWidget {
  final bool isLeft;

  const _SpineGradient({required this.isLeft});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: isLeft ? Alignment.centerRight : Alignment.centerLeft,
          end: isLeft ? Alignment.centerLeft : Alignment.centerRight,
          colors: [
            Colors.black.withValues(alpha: 0.25),
            Colors.transparent,
            Colors.transparent,
          ],
          stops: const [0.0, 0.12, 1.0],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Page skeleton (loading placeholder)
// ---------------------------------------------------------------------------

class _PageSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1E1E1E),
      child: Center(
        child: Icon(
          Icons.auto_stories_outlined,
          size: 40.sp,
          color: Colors.white.withValues(alpha: 0.1),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Page number badge
// ---------------------------------------------------------------------------

class _PageNumberBadge extends StatelessWidget {
  final int pageNumber;

  const _PageNumberBadge({required this.pageNumber});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.45),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Text(
            '$pageNumber',
            style: TextStyle(
              fontSize: 11.sp,
              color: Colors.white.withValues(alpha: 0.7),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Glass Header
// ---------------------------------------------------------------------------

class GlassHeader extends StatelessWidget {
  final String storyTitle;
  final int currentPage;
  final int totalSpreads;
  final VoidCallback onSettingsPressed;
  final VoidCallback onLogoutPressed;

  const GlassHeader({
    super.key,
    required this.storyTitle,
    required this.currentPage,
    required this.totalSpreads,
    required this.onSettingsPressed,
    required this.onLogoutPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black.withValues(alpha: 0.6), Colors.transparent],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Right: Settings + Title
          Row(
            children: [
              _GlassIconButton(
                icon: Icons.settings_outlined,
                onPressed: onSettingsPressed,
              ),
              SizedBox(width: 12.w),
              _StoryIndicator(
                title: storyTitle,
                currentPage: currentPage,
                totalSpreads: totalSpreads,
              ),
            ],
          ),

          // Left: Logo + Logout
          Row(
            children: [
              SizedBox(width: 12.w),
              _LogoutButton(onPressed: onLogoutPressed),
            ],
          ),
        ],
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _GlassIconButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            width: 38.w,
            height: 38.h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: Icon(icon, size: 18.sp, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class _StoryIndicator extends StatelessWidget {
  final String title;
  final int currentPage;
  final int totalSpreads;

  const _StoryIndicator({
    required this.title,
    required this.currentPage,
    required this.totalSpreads,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
          ),
          child: Row(
            children: [
              Container(
                width: 7.w,
                height: 7.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF4ADE80),
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                title,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (totalSpreads > 0) ...[
                SizedBox(width: 8.w),
                Text(
                  '${currentPage + 1}/$totalSpreads',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _LogoutButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: Row(
              children: [
                Text(
                  'خروج',
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 6.w),
                Icon(Icons.logout, size: 15.sp, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Glass Footer
// ---------------------------------------------------------------------------

class GlassFooter extends StatelessWidget {
  final bool isPlaying;
  final double progress;
  final String currentTime;
  final String totalTime;
  final VoidCallback onPlayPausePressed;
  final Function(double) onProgressChanged;
  final VoidCallback onNextPressed;
  final VoidCallback onPreviousPressed;
  final bool isReadAloudEnabled;
  final Function(bool) onReadAloudToggled;
  final int currentSpread;
  final int totalSpreads;

  const GlassFooter({
    super.key,
    required this.isPlaying,
    required this.progress,
    required this.currentTime,
    required this.totalTime,
    required this.onPlayPausePressed,
    required this.onProgressChanged,
    required this.onNextPressed,
    required this.onPreviousPressed,
    required this.isReadAloudEnabled,
    required this.onReadAloudToggled,
    required this.currentSpread,
    required this.totalSpreads,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(28.r),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Top row: speed + read-aloud ──────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.speed,
                          size: 16.sp,
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          '1×',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.white.withValues(alpha: 0.5),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'اقرأ لي',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        _ToggleSwitch(
                          value: isReadAloudEnabled,
                          onToggle: onReadAloudToggled,
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 14.h),

                // ── Bottom row: progress + controls ──────────────────────
                Row(
                  children: [
                    // Time
                    SizedBox(
                      width: 42.w,
                      child: Text(
                        currentTime,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.white.withValues(alpha: 0.55),
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),

                    SizedBox(width: 6.w),

                    // Progress bar
                    Expanded(
                      child: _ProgressBar(
                        progress: progress,
                        onChanged: onProgressChanged,
                      ),
                    ),

                    SizedBox(width: 6.w),

                    SizedBox(
                      width: 42.w,
                      child: Text(
                        totalTime,
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.white.withValues(alpha: 0.55),
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),

                    SizedBox(width: 10.w),

                    // Playback controls
                    _PlaybackControls(
                      isPlaying: isPlaying,
                      onPrevious: onPreviousPressed,
                      onPlayPause: onPlayPausePressed,
                      onNext: onNextPressed,
                    ),
                  ],
                ),

                // ── Page dots ────────────────────────────────────────────
                if (totalSpreads > 0) ...[
                  SizedBox(height: 12.h),
                  _PageDots(current: currentSpread, total: totalSpreads),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Progress bar
// ---------------------------------------------------------------------------

class _ProgressBar extends StatelessWidget {
  final double progress;
  final ValueChanged<double> onChanged;

  const _ProgressBar({required this.progress, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        Container(
          height: 4.h,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(2.r),
          ),
        ),
        FractionallySizedBox(
          widthFactor: progress.clamp(0.0, 1.0),
          alignment: Alignment.centerLeft,
          child: Container(
            height: 4.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFACC15),
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
        ),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4.h,
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6.r),
            overlayShape: RoundSliderOverlayShape(overlayRadius: 12.r),
            activeTrackColor: Colors.transparent,
            inactiveTrackColor: Colors.transparent,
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
    );
  }
}

// ---------------------------------------------------------------------------
// Playback controls
// ---------------------------------------------------------------------------

class _PlaybackControls extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onPrevious;
  final VoidCallback onPlayPause;
  final VoidCallback onNext;

  const _PlaybackControls({
    required this.isPlaying,
    required this.onPrevious,
    required this.onPlayPause,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: onPrevious,
          child: Icon(
            Icons.skip_previous_rounded,
            size: 22.sp,
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
        SizedBox(width: 10.w),
        GestureDetector(
          onTap: onPlayPause,
          child: Container(
            width: 42.w,
            height: 42.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFACC15),
              borderRadius: BorderRadius.circular(21.r),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFACC15).withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
              size: 24.sp,
              color: const Color(0xFF061715),
            ),
          ),
        ),
        SizedBox(width: 10.w),
        GestureDetector(
          onTap: onNext,
          child: Icon(
            Icons.skip_next_rounded,
            size: 22.sp,
            color: Colors.white.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Page dots indicator
// ---------------------------------------------------------------------------

class _PageDots extends StatelessWidget {
  final int current;
  final int total;

  const _PageDots({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    // Show at most 7 dots; use a sliding window for long stories
    const maxVisible = 7;
    final clampedTotal = total.clamp(0, maxVisible);
    final offset = (current - maxVisible ~/ 2).clamp(
      0,
      (total - maxVisible).clamp(0, total),
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(clampedTotal, (i) {
        final realIndex = i + offset;
        final isActive = realIndex == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: EdgeInsets.symmetric(horizontal: 3.w),
          width: isActive ? 18.w : 6.w,
          height: 6.h,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFFFACC15)
                : Colors.white.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(3.r),
          ),
        );
      }),
    );
  }
}

// ---------------------------------------------------------------------------
// Toggle switch
// ---------------------------------------------------------------------------

class _ToggleSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onToggle;

  const _ToggleSwitch({required this.value, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onToggle(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 40.w,
        height: 22.h,
        decoration: BoxDecoration(
          color: value
              ? const Color(0xFFFACC15)
              : Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          alignment: value ? Alignment.centerLeft : Alignment.centerRight,
          child: Container(
            width: 18.w,
            height: 18.h,
            margin: EdgeInsets.symmetric(horizontal: 2.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9.r),
            ),
          ),
        ),
      ),
    );
  }
}
