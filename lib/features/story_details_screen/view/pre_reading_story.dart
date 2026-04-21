import 'dart:developer';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/features/stories/models/get_stories_retrieve/get_stories_retrieve_model.dart';
import 'package:layan_plus/features/stories/view_model/audio_cubit.dart';
import 'package:layan_plus/features/stories/view_model/stories_cubit.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/features/stories/view_model/stories_state.dart';

class ActionBtns extends StatefulWidget {
  final String storyId;

  const ActionBtns({super.key, required this.storyId});

  @override
  State<ActionBtns> createState() => _ActionBtnsState();
}

class _ActionBtnsState extends State<ActionBtns> {
  bool _isLoading = false;

  void _showSubscribeModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        margin: EdgeInsets.all(16.w),
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: const Color(0xFF1E294B),
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
            SizedBox(height: 24.h),
            Container(
              width: 80.w,
              height: 80.w,
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.workspace_premium,
                size: 40.sp,
                color: const Color(0xFFFFD700),
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              'قصة مدفوعة',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              'هذه القصة متاحة للمشتركين فقط. اشترك الآن للوصول إلى جميع القصص والمحتوى الحصري!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade300,
                height: 1.5,
              ),
            ),
            SizedBox(height: 24.h),
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
                context.push(RoutePaths.subscriptionPlansPage);
              },
              child: Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700),
                  borderRadius: BorderRadius.circular(32.r),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFD700).withValues(alpha: 0.3),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.card_membership,
                      color: const Color(0xFF00103A),
                      size: 24.sp,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'عرض الخطط',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF00103A),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12.h),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: double.infinity,
                height: 48.h,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(24.r),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: Center(
                  child: Text(
                    'ليس الآن',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  Future<void> _handleAudioTap(String? audioUrl, AudioCubit audioCubit) async {
    if (audioUrl == null || audioUrl.isEmpty) {
      final loc = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loc.noAudioFile),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
      return;
    }

    final previousStatus = audioCubit.state.status;
    try {
      await audioCubit.play(audioUrl);
      final newStatus = audioCubit.state.status;
      if (newStatus == AudioStatus.error) {
        final errorMsg = audioCubit.state.errorMessage?.toLowerCase() ?? '';
        if (errorMsg.contains('subscription') ||
            errorMsg.contains('اشتراك') ||
            errorMsg.contains('paid') ||
            errorMsg.contains('مدفوع') ||
            errorMsg.contains('403') ||
            errorMsg.contains('permission') ||
            errorMsg.contains('صلاحية')) {
          _showSubscribeModal(context);
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  errorMsg.isNotEmpty ? errorMsg : 'حدث خطأ في تشغيل الصوت',
                ),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            );
          }
        }
      }
    } catch (e) {
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('subscription') ||
          errorStr.contains('اشتراك') ||
          errorStr.contains('paid') ||
          errorStr.contains('403') ||
          errorStr.contains('permission')) {
        _showSubscribeModal(context);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('حدث خطأ في تشغيل الصوت'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          );
        }
      }
    }
  }

  Future<void> _navigateToReader(
    BuildContext context,
    StoriesCubit storiesCubit,
  ) async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await storiesCubit.getStoriesRetrieve(storyId: widget.storyId);
      final state = storiesCubit.state;

      if (state is StoriesRetrieveSuccessState) {
        if (context.mounted) {
          final story = storiesCubit.storiesRetrieveModel;
          final audioCubit = context.read<AudioCubit>();
          context.push(
            RoutePaths.storyReaderScreen,
            extra: {
              'storyId': widget.storyId,
              'storiesCubit': storiesCubit,
              'storyModel': story,
              'audioCubit': audioCubit,
            },
          );
        }
      } else if (state is StoriesRetrieveErrorState) {
        final error = storiesCubit.storiesRetrieveError?.toLowerCase() ?? '';
        if (storiesCubit.isSubscriptionError(error) ||
            error.contains('subscription') ||
            error.contains('اشتراك') ||
            error.contains('paid') ||
            error.contains('403') ||
            error.contains('permission') ||
            error.contains('صلاحية')) {
          _showSubscribeModal(context);
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  storiesCubit.storiesRetrieveError ?? 'حدث خطأ غير متوقع',
                ),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            );
          }
        }
      }
    } catch (e) {
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('subscription') ||
          errorStr.contains('اشتراك') ||
          errorStr.contains('paid') ||
          errorStr.contains('403')) {
        _showSubscribeModal(context);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('حدث خطأ غير متوقع'),
              backgroundColor: Colors.red,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          );
        }
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final storiesCubit = context.read<StoriesCubit>();
    final story = storiesCubit.storiesRetrieveModel;
    final audioUrl = story?.accentAudioFiles?.arEg?.url;

    return BlocBuilder<AudioCubit, AudioState>(
      builder: (context, audioState) {
        final isPlaying = audioState.isPlaying;
        final isPaused = audioState.isPaused;
        final isActive = audioState.isActive;
        final isLoading = audioState.isLoading;

        return Column(
          children: [
            GestureDetector(
              onTap: _isLoading
                  ? null
                  : () => _navigateToReader(context, storiesCubit),
              child: Container(
                width: double.infinity,
                height: 56.h,
                decoration: BoxDecoration(
                  color: _isLoading
                      ? Colors.grey.shade700
                      : const Color(0xFFFFD700),
                  borderRadius: BorderRadius.circular(32.r),
                  border: Border.all(
                    color: _isLoading
                        ? Colors.grey.shade600
                        : const Color(0xFFFFC107),
                    width: 1,
                  ),
                  boxShadow: _isLoading
                      ? null
                      : [
                          BoxShadow(
                            color: const Color(
                              0xFFFFD700,
                            ).withValues(alpha: 0.2),
                            blurRadius: 20,
                          ),
                        ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_isLoading)
                      SizedBox(
                        width: 20.w,
                        height: 20.h,
                        child: const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    else
                      Icon(
                        Icons.menu_book,
                        color: const Color(0xFF00103A),
                        size: 24.sp,
                      ),
                    SizedBox(width: 12.w),
                    Text(
                      _isLoading ? 'جارٍ التحميل...' : 'قراءة القصة',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: _isLoading
                            ? Colors.grey.shade400
                            : const Color(0xFF00103A),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12.h),
            Column(
              children: [
                GestureDetector(
                  onTap: () =>
                      _handleAudioTap(audioUrl, context.read<AudioCubit>()),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(32.r),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                      child: Container(
                        width: double.infinity,
                        height: 56.h,
                        decoration: BoxDecoration(
                          color: isActive
                              ? const Color(0xFFFFD700).withValues(alpha: 0.15)
                              : const Color(0xFFFFFFFF).withValues(alpha: 0.07),
                          borderRadius: BorderRadius.circular(32.r),
                          border: Border.all(
                            color: isActive
                                ? const Color(0xFFFFD700).withValues(alpha: 0.4)
                                : const Color(
                                    0xFFFFFFFF,
                                  ).withValues(alpha: 0.2),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (isLoading)
                              SizedBox(
                                width: 20.w,
                                height: 20.h,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            else
                              Icon(
                                isPlaying
                                    ? Icons.pause_rounded
                                    : isPaused
                                    ? Icons.play_arrow_rounded
                                    : Icons.headphones,
                                color: isActive
                                    ? const Color(0xFFFFD700)
                                    : Colors.white,
                                size: 24.sp,
                              ),
                            SizedBox(width: 12.w),
                            Text(
                              isPlaying
                                  ? 'إيقاف مؤقت'
                                  : isPaused
                                  ? 'استكمال الاستماع'
                                  : 'الاستماع للصوت',
                              style: TextStyle(
                                fontFamily: 'Tajawal',
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w500,
                                color: isActive
                                    ? const Color(0xFFFFD700)
                                    : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if (isActive) ...[
                  SizedBox(height: 12.h),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFFFFFFFF,
                          ).withValues(alpha: 0.07),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: const Color(
                              0xFFFFFFFF,
                            ).withValues(alpha: 0.1),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: const Color(0xFFFFD700),
                                inactiveTrackColor: Colors.white.withValues(
                                  alpha: 0.2,
                                ),
                                thumbColor: const Color(0xFFFFD700),
                                overlayColor: const Color(
                                  0xFFFFD700,
                                ).withValues(alpha: 0.2),
                                thumbShape: RoundSliderThumbShape(
                                  enabledThumbRadius: 6.r,
                                ),
                                trackHeight: 3.h,
                              ),
                              child: Slider(
                                value: audioState.duration.inSeconds > 0
                                    ? audioState.position.inSeconds
                                          .toDouble()
                                          .clamp(
                                            0,
                                            audioState.duration.inSeconds
                                                .toDouble(),
                                          )
                                    : 0,
                                min: 0,
                                max: audioState.duration.inSeconds > 0
                                    ? audioState.duration.inSeconds.toDouble()
                                    : 1,
                                onChanged: (value) {
                                  context.read<AudioCubit>().seekToPercent(
                                    value / audioState.duration.inSeconds,
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8.w),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    context.read<AudioCubit>().formatDuration(
                                      audioState.duration,
                                    ),
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      color: Colors.white.withValues(
                                        alpha: 0.5,
                                      ),
                                      fontFamily: 'Tajawal',
                                    ),
                                  ),
                                  Text(
                                    context.read<AudioCubit>().formatDuration(
                                      audioState.position,
                                    ),
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      color: const Color(0xFFFFD700),
                                      fontFamily: 'Tajawal',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        );
      },
    );
  }
}

class PreReadingStory extends StatefulWidget {
  final String storyId;

  const PreReadingStory({super.key, required this.storyId});

  @override
  State<PreReadingStory> createState() => _PreReadingStoryState();
}

class _PreReadingStoryState extends State<PreReadingStory> {
  @override
  void initState() {
    super.initState();

    log("this is story id from init ${widget.storyId}");
    context.read<StoriesCubit>().getStoriesRetrieve(storyId: widget.storyId);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF00103A),
        body: Stack(
          children: [
            // Background blur blobs
            Positioned(
              top: -60.h,
              left: -60.w,
              child: Container(
                width: 300.w,
                height: 300.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF0A2472).withValues(alpha: 0.20),
                  shape: BoxShape.circle,
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),
            Positioned(
              top: 250.h,
              right: 0,
              child: Container(
                width: 250.w,
                height: 250.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF1A237E).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),

            // Main content
            BlocBuilder<StoriesCubit, StoriesState>(
              builder: (context, state) {
                if (state is StoriesRetrieveLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFFFFD700)),
                  );
                }

                if (state is StoriesRetrieveErrorState) {
                  final error = context
                      .read<StoriesCubit>()
                      .storiesRetrieveError;
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          error ?? 'حدث خطأ غير متوقع',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14.sp,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 16.h),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFD700),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(1000.r),
                            ),
                          ),
                          onPressed: () => context
                              .read<StoriesCubit>()
                              .getStoriesRetrieve(storyId: widget.storyId),
                          child: Text(
                            'إعادة المحاولة',
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final story = context.read<StoriesCubit>().storiesRetrieveModel;

                return SafeArea(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                      left: 20.w,
                      right: 20.w,
                      top: 24.h,
                      bottom: 100.h,
                    ),
                    child: Column(
                      children: [
                        _buildHeader(context),
                        SizedBox(height: 8.h),
                        _buildMetaPills(story),
                        SizedBox(height: 24.h),
                        _buildTitleSection(story),
                        SizedBox(height: 24.h),
                        ActionBtns(storyId: widget.storyId),
                        SizedBox(height: 24.h),
                        if (story?.learningGoals != null &&
                            story!.learningGoals!.isNotEmpty)
                          _buildLearningGoals(story.learningGoals!),
                        SizedBox(height: 16.h),
                        _buildRewardsCard(story),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildGlassPillButton(Icons.arrow_back, () => context.pop()),
        Row(
          children: [
            _buildGlassPillButton(Icons.bookmark_border, () {}),
            SizedBox(width: 8.w),
            _buildGlassPillButton(Icons.share, () {}),
          ],
        ),
      ],
    );
  }

  Widget _buildGlassPillButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: const Color(0xFFFFFFFF).withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Center(
              child: Icon(icon, color: Colors.white, size: 24.sp),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetaPills(GetStoriesRetrieveModel? story) {
    // Estimate reading time from page count (avg 1 min per page)
    final pageCount = story?.pages?.length ?? 0;
    final readingTime = pageCount > 0 ? '$pageCount دقائق' : '١٠ دقائق';
    final isMultiLang = (story?.availableLanguages?.length ?? 0) > 1;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildMetaPill(Icons.schedule, readingTime),
        if (isMultiLang) ...[
          SizedBox(width: 8.w),
          _buildMetaPill(Icons.translate, 'ثنائي اللغة'),
        ],
        if (story?.isFree == true) ...[
          SizedBox(width: 8.w),
          _buildMetaPill(Icons.lock_open, 'مجاني'),
        ],
      ],
    );
  }

  Widget _buildMetaPill(IconData icon, String text) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF).withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: const Color(0xFFFFD700), size: 18.sp),
              SizedBox(width: 6.w),
              Text(
                text,
                style: TextStyle(
                  fontFamily: 'Tajawal',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFFE2E8F0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitleSection(GetStoriesRetrieveModel? story) {
    final title = story?.title?.ar ?? '';
    final subtitle = story?.subtitle?.ar ?? '';
    final description = story?.description?.ar ?? '';

    return Column(
      children: [
        if (subtitle.isNotEmpty)
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 32.sp,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              height: 1.2,
            ),
          ),
        SizedBox(height: 4.h),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFFFFD700), Colors.white],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ).createShader(bounds),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 36.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 4,
                ),
              ],
            ),
          ),
        ),
        if (description.isNotEmpty) ...[
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.only(right: 16.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 4.w,
                  height: 80.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD700),
                    borderRadius: BorderRadius.circular(2.r),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.6),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    description,
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w300,
                      color: const Color(0xFFE2E8F0).withValues(alpha: 0.9),
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildLearningGoals(List<dynamic> goals) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: const Color(0xFF1E325A).withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(32.r),
            border: Border.all(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.12),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 30,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.only(bottom: 12.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: const Color(0xFFFFFFFF).withValues(alpha: 0.05),
                      width: 1,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.psychology,
                      color: const Color(0xFFFFD700),
                      size: 24.sp,
                    ),
                    SizedBox(width: 12.w),
                    Text(
                      'أهداف التعلم',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20.h),
              ...goals.asMap().entries.map((entry) {
                final goal = entry.value;
                // goal could be a String or Map with 'ar' key
                final goalText = goal is String
                    ? goal
                    : (goal is Map
                          ? (goal['ar'] ?? goal.toString())
                          : goal.toString());
                return Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: _buildGoalItem(goalText),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGoalItem(String text) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF).withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: const Color(0xFFFFFFFF).withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: const Color(0xFFF1F5F9),
            ),
          ),
          Icon(Icons.check, color: const Color(0xFFFFD700), size: 20.sp),
        ],
      ),
    );
  }

  Widget _buildRewardsCard(GetStoriesRetrieveModel? story) {
    final points = story?.points ?? 50;

    return ClipRRect(
      borderRadius: BorderRadius.circular(32.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.all(24.w),
          decoration: BoxDecoration(
            color: const Color(0xFF1E325A).withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(32.r),
            border: Border.all(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.12),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 30,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.emoji_events,
                        color: const Color(0xFFFFD700),
                        size: 24.sp,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'المكافآت',
                        style: TextStyle(
                          fontFamily: 'Tajawal',
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Padding(
                    padding: EdgeInsets.only(right: 32.w),
                    child: Text(
                      'عند إكمال القصة',
                      style: TextStyle(
                        fontFamily: 'Tajawal',
                        fontSize: 12.sp,
                        color: const Color(0xFFCBD5E1),
                      ),
                    ),
                  ),
                ],
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(24.r),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                  child: Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFFFF).withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(24.r),
                      border: Border.all(
                        color: const Color(0xFFFFFFFF).withValues(alpha: 0.05),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 40.w,
                          height: 40.h,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFDE68A), Color(0xFFD97706)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFFEF3C7),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(
                                  0xFFFFD700,
                                ).withValues(alpha: 0.4),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Icon(
                              Icons.monetization_on,
                              color: const Color(0xFF00103A),
                              size: 20.sp,
                            ),
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          '+$points',
                          textDirection: TextDirection.ltr,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFFFFD700),
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'XP',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 9.sp,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFFCBD5E1),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
