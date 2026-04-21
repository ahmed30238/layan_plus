import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/theme/text_styles.dart';

import '../../view_model/alerts_schedule_cubit.dart';
import '../../view_model/alerts_schedule_state.dart';

class AlertsSchedulePage extends StatelessWidget {
  const AlertsSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _AlertsSchedulePageContent();
  }
}

class _AlertsSchedulePageContent extends StatelessWidget {
  const _AlertsSchedulePageContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AlertsScheduleCubit, AlertsScheduleState>(
      builder: (context, state) {
        if (state is AlertsScheduleLoading) {
          return Center(
            child: CircularProgressIndicator(color: Color(0xFF1A56DB)),
          );
        }

        final cubit = context.read<AlertsScheduleCubit>();

         return SingleChildScrollView(
           padding: EdgeInsets.symmetric(horizontal: 16.w),
           child: Column(
             children: [
               SizedBox(height: 16.h),
               _buildBedtimeSection(context, cubit),
               SizedBox(height: 24.h),
               _buildFamilyTimeSection(context, cubit),
               SizedBox(height: 24.h),
               Divider(
                 color: Colors.white.withValues(alpha: 0.05),
                 thickness: 1,
               ),
               SizedBox(height: 24.h),
               _buildGeneralNotifications(context, cubit),
               SizedBox(height: 60.h),
             ],
           ),
         );
      },
    );
  }

   Widget _buildBedtimeSection(BuildContext context, AlertsScheduleCubit cubit) {
     final loc = AppLocalizations.of(context)!;
     return _buildGlassPanel(
       child: Column(
         children: [
           Row(
             mainAxisAlignment: MainAxisAlignment.end,
             children: [
              Text(
                loc.bedtimeStoryAlert,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 18,
                  color: const Color(0xFFE9D5FF),
                ),
              ),
              SizedBox(width: 8.w),
              Icon(
                Icons.nightlight_round,
                color: const Color(0xFFA78BFA),
                size: 24.sp,
              ),
            ],
          ),
          SizedBox(height: 24.h),
          ...cubit.bedtimeSchedule.entries.map((entry) {
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildScheduleItem(
                day: entry.key,
                time: cubit.bedtimeTime[entry.key]!,
                isEnabled: entry.value,
                onChanged: (value) {
                  cubit.toggleBedtimeSchedule(entry.key);
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFamilyTimeSection(BuildContext context, AlertsScheduleCubit cubit) {
    final loc = AppLocalizations.of(context)!;
    return _buildGlassPanel(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                loc.familyQualityTime,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 18,
                  color: const Color(0xFFBBF7D0),
                ),
              ),
              SizedBox(width: 8.w),
              Icon(
                Icons.volunteer_activism_rounded,
                color: const Color(0xFF34D399),
                size: 24.sp,
              ),
            ],
          ),
          SizedBox(height: 24.h),
          ...cubit.familyTimeSchedule.entries.map((entry) {
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: _buildScheduleItem(
                day: entry.key,
                time: cubit.familyTimeTime[entry.key]!,
                isEnabled: entry.value,
                onChanged: (value) {
                  cubit.toggleFamilyTimeSchedule(entry.key);
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildGeneralNotifications(BuildContext context, AlertsScheduleCubit cubit) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          loc.generalNotifications,
          style: MainTextStyle.boldTextStyle(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 24.h),
        _buildNotificationItem(
          title: loc.newStories,
          subtitle: loc.newStoriesSubtitle,
          value: cubit.newStoriesNotif,
          onChanged: (value) {
            cubit.toggleNewStoriesNotif();
          },
        ),
        SizedBox(height: 24.h),
        _buildNotificationItem(
          title: loc.childAchievements,
          subtitle: loc.childAchievementsSubtitle,
          value: cubit.childAchievementsNotif,
          onChanged: (value) {
            cubit.toggleChildAchievementsNotif();
          },
        ),
        SizedBox(height: 24.h),
        _buildNotificationItem(
          title: loc.appUpdates,
          subtitle: loc.appUpdatesSubtitle,
          value: cubit.appUpdatesNotif,
          onChanged: (value) {
            cubit.toggleAppUpdatesNotif();
          },
        ),
      ],
    );
  }

  Widget _buildGlassPanel({required Widget child}) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFF1e293b).withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildScheduleItem({
    required String day,
    required String time,
    required bool isEnabled,
    required Function(bool) onChanged,
  }) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                Text(
                  time,
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 14,
                    color: isEnabled
                        ? const Color(0xFFE5E7EB)
                        : const Color(0xFF9CA3AF),
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(
                  Icons.schedule_rounded,
                  size: 12.sp,
                  color: isEnabled
                      ? const Color(0xFF9CA3AF)
                      : const Color(0xFF6B7280),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Text(
                day,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                  color: isEnabled ? Colors.white : const Color(0xFFD1D5DB),
                ),
              ),
              SizedBox(width: 16.w),
              _buildCustomToggle(value: isEnabled, onChanged: onChanged),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCustomToggle(value: value, onChanged: onChanged),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                subtitle,
                style: MainTextStyle.regularTextStyle(
                  fontSize: 12,
                  color: const Color(0xFF9CA3AF),
                ),
                textAlign: TextAlign.right,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCustomToggle({
    required bool value,
    required Function(bool) onChanged,
  }) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 48.w,
        height: 24.h,
        decoration: BoxDecoration(
          color: value ? const Color(0xFF1A56DB) : const Color(0xFF4B5563),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 20.w,
            height: 20.h,
            margin: EdgeInsets.symmetric(horizontal: 2.w),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: value ? const Color(0xFF1A56DB) : Colors.transparent,
                width: 4,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
