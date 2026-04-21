 import 'package:flutter/material.dart';
 import 'package:flutter_bloc/flutter_bloc.dart';
 import 'package:flutter_screenutil/flutter_screenutil.dart';
 import 'package:layan_plus/core/theme/text_styles.dart';
 import 'package:layan_plus/core/lang/app_localizations.dart';
 import '../../view_model/dash_board_settings_cubit.dart';
 import '../../view_model/dash_board_settings_state.dart';

class SubscriptionPage extends StatefulWidget {
  const SubscriptionPage({super.key});

  @override
  State<SubscriptionPage> createState() => _SubscriptionPageState();
}

class _SubscriptionPageState extends State<SubscriptionPage> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<DashBoardSettingsCubit>();
    cubit.getSubscriptionStatus();
    cubit.getSubscriptionUsage();
  }

   @override
   Widget build(BuildContext context) {
     return BlocBuilder<DashBoardSettingsCubit, DashBoardSettingsState>(
      builder: (context, state) {
        final cubit = context.read<DashBoardSettingsCubit>();
        final isLoading = state is GetSubscriptionStatusLoadingState ||
            state is GetSubscriptionUsageLoadingState;

        if (isLoading) {
          return SizedBox(
            height: 200.h,
            child: const Center(
              child: CircularProgressIndicator(color: Color(0xFFFFD60A)),
            ),
          );
        }

        final status = cubit.getSubscriptionStatusModel;
        final usage = cubit.getSubscriptionUsageModel;

         return Column(
           children: [
             _buildCurrentPlanCard(context, status, usage),
             SizedBox(height: 20.h),
             _buildUsageCard(context, usage),
             SizedBox(height: 20.h),
             _buildPaymentMethodCard(),
             SizedBox(height: 20.h),
             _buildDangerZoneCard(context),
             SizedBox(height: 100.h),
           ],
         );
      },
    );
  }

   Widget _buildCurrentPlanCard(BuildContext context, status, usage) {
     final loc = AppLocalizations.of(context)!;
     final isSubscribed = status?.isSubscribed ?? false;
     final maxStories = status?.limits?.maxStoriesPerMonth;
     final maxAudio = status?.limits?.maxAudioPlaysPerDay;
     final upgradeMsg = status?.upgradeMessage?.ar;

     return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 3.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isSubscribed
                      ? [const Color(0xFFFFD60A), const Color(0xFFFFA000)]
                      : [Colors.grey.shade600, Colors.grey.shade400],
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text(
                           loc.currentPlan,
                           style: MainTextStyle.boldTextStyle(
                             fontSize: 24,
                             color: Colors.white,
                           ),
                         ),
                         SizedBox(height: 4.h),
                         Text(
                           isSubscribed
                               ? loc.subscribedToFamilyPlan
                               : (upgradeMsg ?? loc.noActiveSubscription),
                           style: MainTextStyle.regularTextStyle(
                             fontSize: 14,
                             color: const Color(0xFFCBD5E1),
                           ),
                         ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 12.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: isSubscribed
                          ? const Color(0xFFFFD60A).withValues(alpha: 0.1)
                          : Colors.grey.withValues(alpha: 0.1),
                      border: Border.all(
                        color: isSubscribed
                            ? const Color(0xFFFFD60A).withValues(alpha: 0.3)
                            : Colors.grey.withValues(alpha: 0.3),
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                     child: Text(
                       isSubscribed ? loc.activeStatus : loc.inactiveStatus,
                       style: MainTextStyle.boldTextStyle(
                         fontSize: 12,
                         color: isSubscribed
                             ? const Color(0xFFFFD60A)
                             : Colors.grey,
                       ),
                     ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              // Limits info
              if (maxStories != null || maxAudio != null) ...[
                Container(
                  height: 1,
                  color: Colors.white.withValues(alpha: 0.1),
                ),
                SizedBox(height: 16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                     if (maxStories != null)
                       _buildLimitItem(
                         icon: Icons.menu_book,
                         label: loc.storiesPerMonth,
                         value: '$maxStories',
                       ),
                     if (maxAudio != null)
                       _buildLimitItem(
                         icon: Icons.headphones,
                         label: loc.audioPlaysPerDay,
                         value: '$maxAudio',
                       ),
                     if (status?.limits?.maxChildren != null)
                       _buildLimitItem(
                         icon: Icons.child_care,
                         label: loc.childrenCount,
                         value: '${status!.limits!.maxChildren}',
                       ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLimitItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFFFFD60A), size: 20.sp),
        SizedBox(height: 4.h),
        Text(
          value,
          style: MainTextStyle.boldTextStyle(
            fontSize: 18,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: MainTextStyle.regularTextStyle(fontSize: 10, color: const Color(0xFF94A3B8)),
        ),
      ],
    );
  }

   Widget _buildUsageCard(BuildContext context, usage) {
     final loc = AppLocalizations.of(context)!;
     if (usage == null) return const SizedBox.shrink();

    final storiesRead = usage.storiesReadThisMonth ?? 0;
    final maxStories = usage.limits?.maxStoriesPerMonth ?? 1;
    final audioPlays = usage.audioPlaysToday ?? 0;
    final maxAudio = usage.limits?.maxAudioPlaysPerDay ?? 1;
    final childrenCount = usage.childrenCount ?? 0;
    final maxChildren = usage.limits?.maxChildren ?? 1;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
         children: [
           Text(
             loc.currentUsage,
             style: MainTextStyle.boldTextStyle(
               fontSize: 20,
               color: Colors.white,
             ),
           ),
           SizedBox(height: 20.h),
           _buildUsageBar(
             icon: Icons.menu_book,
             label: loc.storiesReadThisMonth,
             current: storiesRead,
             max: maxStories,
           ),
           SizedBox(height: 16.h),
           _buildUsageBar(
             icon: Icons.headphones,
             label: loc.dailyAudioPlays,
             current: audioPlays,
             max: maxAudio,
           ),
           SizedBox(height: 16.h),
           _buildUsageBar(
             icon: Icons.child_care,
             label: loc.childrenAdded,
             current: childrenCount,
             max: maxChildren,
           ),
        ],
      ),
    );
  }

  Widget _buildUsageBar({
    required IconData icon,
    required String label,
    required int current,
    required int max,
  }) {
    final ratio = (current / max).clamp(0.0, 1.0);
    final isNearLimit = ratio >= 0.8;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$current / $max',
              style: MainTextStyle.boldTextStyle(
                fontSize: 14,
                color: isNearLimit ? const Color(0xFFF87171) : Colors.white,
              ),
            ),
            Row(
              children: [
                Text(
                  label,
                  style: MainTextStyle.regularTextStyle(
                      fontSize: 12, color: const Color(0xFF94A3B8)),
                ),
                SizedBox(width: 6.w),
                Icon(icon, color: const Color(0xFFFFD60A), size: 14.sp),
              ],
            ),
          ],
        ),
        SizedBox(height: 8.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 6.h,
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation(
              isNearLimit ? const Color(0xFFF87171) : const Color(0xFFFFD60A),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethodCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'طريقة الدفع',
            style: MainTextStyle.boldTextStyle(
              fontSize: 20,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                  color: Colors.white.withValues(alpha: 0.05), width: 1),
            ),
            child: Row(
              children: [
                Container(
                  width: 48.w,
                  height: 48.h,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(Icons.credit_card,
                      color: Colors.white.withValues(alpha: 0.8), size: 24.sp),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Text(
                          'Visa تنتهي بـ 4242',
                          style: MainTextStyle.boldTextStyle(
                              fontSize: 16,
                              color: Colors.white),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'تنتهي في 12/28',
                          style: MainTextStyle.regularTextStyle(
                              fontSize: 12, color: const Color(0xFF94A3B8)),
                        ),
                    ],
                  ),
                ),
                Text(
                  'تحديث',
                  style: MainTextStyle.boldTextStyle(
                      fontSize: 14,
                      color: const Color(0xFFFFD60A)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

   Widget _buildDangerZoneCard(BuildContext context) {
     final loc = AppLocalizations.of(context)!;
     return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
               Row(
                 children: [
                   const Icon(Icons.warning, color: Color(0xFFF87171), size: 20),
                   SizedBox(width: 8.w),
                   Text(
                     loc.dangerZone,
                     style: MainTextStyle.boldTextStyle(
                         fontSize: 20,
                         color: const Color(0xFFF87171)),
                   ),
                 ],
               ),
               SizedBox(height: 8.h),
               Text(
                 loc.cancelSubscriptionWarning,
                 style: MainTextStyle.regularTextStyle(
                     fontSize: 14,
                     color: const Color(0xFFCBD5E1),
                     height: 1.5),
               ),
          SizedBox(height: 24.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor:
                const Color(0xFFFF4D4F).withValues(alpha: 0.1),
                foregroundColor: const Color(0xFFF87171),
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  side: BorderSide(
                    color: const Color(0xFFFF4D4F).withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                elevation: 0,
              ),
               child: Text(
                 loc.cancelSubscription,
                 style: MainTextStyle.boldTextStyle(fontSize: 16),
               ),
            ),
          ),
        ],
      ),
    );
  }
}