import 'dart:developer';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/component/back_button.dart';
import 'package:layan_plus/core/routing/routes.dart';
import 'package:layan_plus/features/adventures_screen/adventures_models/get_adventures_retrieve_model.dart';
import 'package:layan_plus/features/adventures_screen/adventures_models/get_adventures_stories_model.dart';
import 'package:layan_plus/features/adventures_screen/view_model/adventures_cubit.dart';
import 'package:layan_plus/features/adventures_screen/view_model/adventures_state.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:go_router/go_router.dart';

class StoryDetailsScreen extends StatefulWidget {
  final int adventureId;

  const StoryDetailsScreen({super.key, required this.adventureId});

  @override
  State<StoryDetailsScreen> createState() => _StoryDetailsScreenState();
}

class _StoryDetailsScreenState extends State<StoryDetailsScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<AdventuresCubit>();
    cubit.getAdventureRetrieve(adventureId: widget.adventureId);
    cubit.getAdventureStories(adventureId: widget.adventureId);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              BlocBuilder<AdventuresCubit, AdventuresState>(
                builder: (context, state) {
                  final cubit = context.read<AdventuresCubit>();
                  final retrieve = cubit.adventureRetrieveModel;
                  final stories = cubit.adventureStoriesList;

                  // Loading
                  if (state is AdventureRetrieveLoadingState ||
                      state is AdventureStoriesLoadingState) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFFFC107),
                      ),
                    );
                  }

                  // Error
                  if (state is AdventureRetrieveErrorState) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            cubit.adventureRetrieveError ?? loc.unexpectedError,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14.sp,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16.h),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFC107),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(1000.r),
                              ),
                            ),
                            onPressed: () {
                              cubit.getAdventureRetrieve(
                                adventureId: widget.adventureId,
                              );
                              cubit.getAdventureStories(
                                adventureId: widget.adventureId,
                              );
                            },
                            child: Text(
                              loc.retry,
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

                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(height: ResponsiveHelper.getResponsiveValue(context, mobile: 70, tablet: 90).h),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: ResponsiveHelper.getResponsiveValue(context, mobile: 16, tablet: 32).w,
                          ),
                          child: Column(
                            children: [
                              HeroSection(retrieve: retrieve),
                              SizedBox(height: ResponsiveHelper.getResponsiveValue(context, mobile: 32, tablet: 48).h),
                              _buildChaptersList(stories ?? [], loc),
                            ],
                          ),
                        ),
                        SizedBox(height: 96.h),
                      ],
                    ),
                  );
                },
              ),

              _buildGlassHeader(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGlassHeader(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            height: 56.h,
            decoration: BoxDecoration(
              color: const Color(0xFF050B20).withValues(alpha: 0.8),
              border: const Border(
                bottom: BorderSide(
                  color: Color.fromRGBO(255, 255, 255, 0.1),
                  width: 1,
                ),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomBackButton(),
                    SizedBox(width: 32.w),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChaptersList(List<GetAdventuresStoriesModel> stories, AppLocalizations loc) {
    if (stories.isEmpty) {
      return Center(
        child: Text(
          loc.noStoriesAvailable,
          style: TextStyle(color: const Color(0xFF9ca3af), fontSize: 14.sp),
        ),
      );
    }

    return Column(
      children: List.generate(stories.length, (index) {
        final story = stories[index];
        final isCompleted = story.isCompleted ?? false;
        final isFree = story.isFree ?? false;

        final status = isCompleted
            ? ChapterStatus.completed
            : isFree
            ? ChapterStatus.current
            : ChapterStatus.locked;

        return Padding(
          padding: EdgeInsets.only(bottom: 16.h),
          child: ChapterItem(
            title: story.title?.ar ?? '',
            description: story.description?.ar ?? '',
            chapterNumber: '${index + 1}',
            status: status,
            onTap: status != ChapterStatus.locked
                ? () {
                    log("this is story id ${story.id}");
                    context.push(RoutePaths.preReadingStory, extra: story.id);
                  }
                : null,
          ),
        );
      }),
    );
  }
}

// ---- Widgets ----

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const GlassCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: const Color(0xFF131a33).withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: const Color.fromRGBO(255, 255, 255, 0.1),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 6,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

enum ChapterStatus { completed, current, locked }

class ChapterItem extends StatelessWidget {
  final String title;
  final String description;
  final String chapterNumber;
  final ChapterStatus status;
  final VoidCallback? onTap;

  const ChapterItem({
    super.key,
    required this.title,
    required this.description,
    required this.chapterNumber,
    required this.status,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return GlassCard(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              color: status == ChapterStatus.current
                  ? Colors.white.withValues(alpha: 0.05)
                  : Colors.transparent,
              border: status == ChapterStatus.current
                  ? Border.all(
                      color: const Color(0xFFFFC107).withValues(alpha: 0.5),
                      width: 1,
                    )
                  : null,
            ),
            child: Stack(
              children: [
                if (status == ChapterStatus.current)
                  Positioned(
                    right: -16.w,
                    top: 0,
                    bottom: 0,
                    child: Container(
                      width: 4.w,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107),
                        borderRadius: BorderRadius.circular(2.r),
                        boxShadow: const [
                          BoxShadow(color: Color(0xFFFFC107), blurRadius: 2),
                        ],
                      ),
                    ),
                  ),
                Row(
                  children: [
                    Container(
                      width: 48.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: status == ChapterStatus.current
                            ? const Color(0xFFFFC107)
                            : status == ChapterStatus.completed
                            ? const Color(0xFFFFC107).withValues(alpha: 0.1)
                            : Colors.white.withValues(alpha: 0.05),
                        border: status == ChapterStatus.completed
                            ? Border.all(
                                color: const Color(
                                  0xFFFFC107,
                                ).withValues(alpha: 0.3),
                                width: 2,
                              )
                            : status == ChapterStatus.locked
                            ? Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                                width: 2,
                              )
                            : null,
                        boxShadow: status == ChapterStatus.current
                            ? [
                                BoxShadow(
                                  color: const Color(
                                    0xFFFFC107,
                                  ).withValues(alpha: 0.3),
                                  blurRadius: 20,
                                ),
                              ]
                            : null,
                      ),
                      child: Icon(
                        status == ChapterStatus.locked
                            ? Icons.lock
                            : status == ChapterStatus.current
                            ? Icons.play_arrow_rounded
                            : Icons.check,
                        color: status == ChapterStatus.current
                            ? const Color(0xFF050B20)
                            : status == ChapterStatus.completed
                            ? const Color(0xFFFFC107)
                            : Colors.white.withValues(alpha: 0.5),
                        size: 24.sp,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Expanded(
                                child: Text(
                                  title,
                                  style: TextStyle(
                                    fontSize: 18.sp,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              Text(
                                '${loc.chapter} $chapterNumber',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w700,
                                  color: status == ChapterStatus.locked
                                      ? const Color(
                                          0xFFFFC107,
                                        ).withValues(alpha: 0.7)
                                      : const Color(0xFFFFC107),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: status == ChapterStatus.current
                                  ? const Color(0xFFd1d5db)
                                  : const Color(0xFF9ca3af),
                            ),
                          ),
                        ],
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
}

class HeroSection extends StatelessWidget {
  final GetAdventuresRetrieveModel? retrieve;

  const HeroSection({super.key, required this.retrieve});

  @override
  Widget build(BuildContext context) {
    final progress = retrieve?.progress ?? 0;
    final storyCount = retrieve?.storyCount ?? 0;
    final currentChapter = ((progress / 100) * storyCount).round();
    // final storyId = retrieve.st

    return Column(
      children: [
        // Image with badges
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 375.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(
                  color: const Color.fromRGBO(255, 255, 255, 0.1),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24.r),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    retrieve?.imageUrl != null
                        ? Image.network(
                            retrieve!.imageUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  color: const Color(0xFF131a33),
                                  child: Icon(
                                    Icons.image,
                                    size: 64.sp,
                                    color: Colors.white30,
                                  ),
                                ),
                          )
                        : Container(color: const Color(0xFF131a33)),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            const Color(0xFF050B20).withValues(alpha: 0.6),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Rating Badge
            if (retrieve?.isNew == true)
              Positioned(
                top: 16.h,
                right: 16.w,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF131a33).withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: const Color.fromRGBO(255, 255, 255, 0.1),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        'جديد',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFFFFC107),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            // Trending Badge
            if (retrieve?.isTrending == true)
              Positioned(
                top: 16.h,
                left: 16.w,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF131a33).withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: const Color.fromRGBO(255, 255, 255, 0.1),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        'رائج',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFFFFC107),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),

        SizedBox(height: 16.h),

        // Title
        Text(
          retrieve?.title?.ar ?? '',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 40.sp,
            fontWeight: FontWeight.w800,
            color: Colors.white,
            height: 1.2,
            shadows: [
              Shadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 10,
              ),
            ],
          ),
        ),

        if (retrieve?.subtitle?.ar != null) ...[
          SizedBox(height: 4.h),
          Text(
            retrieve!.subtitle!.ar!,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFFFC107),
            ),
          ),
        ],

        SizedBox(height: 16.h),

        // Description
        Text(
          retrieve?.description?.ar ?? '',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14.sp,
            color: const Color(0xFFd1d5db),
            height: 1.6,
          ),
        ),

        SizedBox(height: 24.h),

        // Progress Card
        GlassCard(
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$progress٪',
                      style: TextStyle(
                        fontSize: 36.sp,
                        fontWeight: FontWeight.w900,
                        color: const Color(0xFFFFC107),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'التقدم الحالي',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: const Color(0xFF9ca3af),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'الفصل $currentChapter من $storyCount',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                Container(
                  width: double.infinity,
                  height: 10.h,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerRight,
                    widthFactor: (progress / 100).clamp(0.0, 1.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107),
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFFFFC107,
                            ).withValues(alpha: 0.5),
                            blurRadius: 10,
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

        SizedBox(height: 16.h),

        // Continue Button
        Material(
          color: const Color(0xFFFFC107),
          borderRadius: BorderRadius.circular(16.r),
          child: InkWell(
            onTap: () => context.push(
              RoutePaths.preReadingStory,
              // add story id as string extra
            ),
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'متابعة: الفصل $currentChapter',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w900,
                      color: const Color(0xFF050B20),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Transform.rotate(
                    angle: 3.14159,
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: const Color(0xFF050B20),
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
