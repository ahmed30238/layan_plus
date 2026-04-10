import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/features/home_page/view/widgets/nav_button.dart';
import 'package:layan_plus/features/home_page/view/widgets/trending_card.dart';
import 'package:layan_plus/features/stories/models/get_stories_featured/get_stories_featured_model.dart';
import 'package:layan_plus/features/stories/view_model/stories_cubit.dart';
import 'package:layan_plus/features/stories/view_model/stories_state.dart';

import '../../../../core/extensions/num.dart';
import '../../../../core/routing/routes.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            const Color(0xFF051129).withValues(alpha: 0.5),
          ],
        ),
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.05),
            width: 1,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(vertical: 32.h),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'الأكثر تداولاً',
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'قصص ألهمت آلاف الأطفال',
                      style: MainTextStyle.regularTextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    NavButton(icon: Icons.chevron_left),
                    SizedBox(width: 8.w),
                    NavButton(icon: Icons.chevron_right),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          BlocBuilder<StoriesCubit, StoriesState>(
            builder: (context, state) {
              if (state is StoriesFeaturedLoadingState) {
                return SizedBox(
                  height: 220.h,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFFFFC600),
                    ),
                  ),
                );
              }

              if (state is StoriesFeaturedErrorState) {
                return SizedBox(
                  height: 220.h,
                  child: Center(
                    child: Text(
                      'حدث خطأ في تحميل القصص',
                      style: MainTextStyle.regularTextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              }

              final stories = context.read<StoriesCubit>().storiesFeaturedList;

              if (stories == null || stories.isEmpty) {
                return SizedBox(
                  height: 220.h,
                  child: Center(
                    child: Text(
                      'لا توجد قصص حالياً',
                      style: MainTextStyle.regularTextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              }

              return SizedBox(
                height: 220.h,
                child: ListView.separated(
                  separatorBuilder: (context, index) => 16.pw,
                  itemBuilder: (context, index) {
                    final story = stories[index];
                    return _buildTrendingCard(context, story);
                  },
                  itemCount: stories.length,
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTrendingCard(BuildContext context, GetStoriesFeaturedModel story) {
    final title = story.title?.ar ?? 'قصة';
    final imageUrl = story.imageUrl ?? '';
    final pageCount = story.pageCount ?? 0;
    final duration = pageCount > 0 ? '$pageCount دقيقة' : 'دقائق';
    final isNew = story.isNew ?? false;
    final isDemo = story.isDemo ?? false;

    String? tag;
    Color? tagColor;
    if (isNew) {
      tag = 'جديد';
      tagColor = const Color(0xFF10B981);
    } else if (isDemo) {
      tag = 'تجريبي';
      tagColor = const Color(0xFF3B82F6);
    }

    return TrendingCard(
      onTap: () => context.push(
        RoutePaths.preReadingStory,
        extra: story.id?.toString() ?? '',
      ),
      title: title,
      rating: '5.0',
      duration: duration,
      imageUrl: imageUrl,
      tag: tag,
      tagColor: tagColor,
    );
  }
}
