import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:layan_plus/core/network/end_points.dart';
import 'package:layan_plus/core/network/network_call.dart';
import 'package:layan_plus/features/children/model/get_children_list_model.dart';
import 'package:layan_plus/features/parent_dashboard/model/parent_dashboard_stats_model.dart';
import 'package:layan_plus/features/profile/model/get_public_subscription_usage_model.dart';

class ParentDashboardRepo {
  static Future<ParentDashboardStatsModel> getDashboardStats() async {
    try {
      final responses = await Future.wait([
        NetworkCall().get(path: EndPoints.getPublicSubscriptionUsage),
        NetworkCall().get(path: EndPoints.getChildrenList),
      ]);

      final usageResponse = responses[0];
      final childrenResponse = responses[1];

      int totalMinutes = 0;
      int totalHours = 0;
      double changePercent = 0;
      int completedStories = 0;
      int newStoriesThisWeek = 0;
      int streakDays = 0;
      int bestStreakDays = 0;
      List<ChildInfo> children = [];

      if (usageResponse?.data != null) {
        final usageData = usageResponse!.data as Map<String, dynamic>;
        final usageModel = GetPublicSubscriptionUsageModel.fromJson(usageData);

        if (usageModel.totals != null) {
          final totals = usageModel.totals!;
          completedStories = totals.totalStoriesRead ?? 0;
          totalMinutes = totals.totalPagesRead != null
              ? (totals.totalPagesRead! * 2)
              : 0;
          totalHours = totalMinutes ~/ 60;
          bestStreakDays = totals.totalStreakDays ?? 0;
        }

        if (usageModel.thisMonth != null) {
          newStoriesThisWeek = usageModel.thisMonth!.storiesRead ?? 0;
        }

        if (usageModel.children != null && usageModel.children!.isNotEmpty) {
          int maxStreak = 0;
          for (var child in usageModel.children!) {
            if (child.currentStreakDays != null &&
                child.currentStreakDays! > maxStreak) {
              maxStreak = child.currentStreakDays!;
            }
          }
          streakDays = maxStreak;
        }
      }

      if (childrenResponse?.data != null) {
        final childrenData = childrenResponse!.data as Map<String, dynamic>;
        final childrenModel = GetChildrenListModel.fromJson(childrenData);

        if (childrenModel.results != null) {
          children = childrenModel.results!.map((child) {
            return ChildInfo(
              id: child.id,
              name: child.name,
              avatar: child.avatar,
              displayName: child.displayName,
              isActive: child.isDefaultChild ?? false,
            );
          }).toList();
        }
      }

      return ParentDashboardStatsModel(
        totalReadingTimeMinutes: totalMinutes,
        totalReadingTimeHours: totalHours,
        readingTimeChangePercent: changePercent,
        streakDays: streakDays,
        bestStreakDays: bestStreakDays,
        completedStoriesCount: completedStories,
        newStoriesThisWeek: newStoriesThisWeek,
        children: children,
      );
    } on DioException catch (e, stack) {
      log('DioException in getDashboardStats', error: e, stackTrace: stack);
      rethrow;
    } catch (e, stack) {
      log('Unexpected error in getDashboardStats', error: e, stackTrace: stack);
      rethrow;
    }
  }
}
