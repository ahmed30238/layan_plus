import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/features/quiz_screen/view/prophet_competition_widgets/glass_panel.dart';
import '../../view_model/quiz_cubit.dart';

class ProphetCompetitionHeader extends StatelessWidget {
  const ProphetCompetitionHeader({super.key});
  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          backgroundColor: AppColors.darkBlueGrey,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          title: Text(
            'تأكيد الخروج',
            style: MainTextStyle.boldTextStyle(
              fontSize: 20,
              color: AppColors.white,
            ),
          ),
          content: Text(
            'هل أنت متأكد من الخروج؟ سيتم فقدان تقدمك الحالي.',
            style: MainTextStyle.regularTextStyle(
              fontSize: 16,
              color: AppColors.textGrey,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(
                'إلغاء',
                style: MainTextStyle.regularTextStyle(
                  fontSize: 16,
                  color: AppColors.textGrey,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                'خروج',
                style: MainTextStyle.boldTextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 48.h, 24.w, 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              _showExitDialog(context);
            },
            child: Row(
              children: [
                Transform.rotate(
                  angle: 3.14159,
                  child: Icon(
                    Icons.logout,
                    size: 24.sp,
                    color: AppColors.textGrey,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  'خروج',
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: AppColors.textGrey,
                  ),
                ),
              ],
            ),
          ),

          // Score (center)
          Column(
            children: [
              Text(
                'النقاط',
                style: MainTextStyle.boldTextStyle(
                  fontSize: 10,
                  color: AppColors.textGrey,
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 4.h),
              Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.storyGold.withValues(alpha: 0.3),
                      blurRadius: 10.r,
                      offset: Offset(0, 2.h),
                    ),
                  ],
                ),
                child: Text(
                  cubit.score.toString(),
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 30,
                    color: AppColors.storyGold,
                  ),
                ),
              ),
            ],
          ),

          // Question counter (right side in RTL)
          GlassPanel(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Row(
                children: [
                  Text(
                    'سؤال',
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: AppColors.textGrey,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: (cubit.currentQuestionIndex + 1).toString(),
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 14,
                            color: const Color(0xFF3B82F6),
                          ),
                        ),
                        TextSpan(
                          text: ' / ',
                          style: MainTextStyle.regularTextStyle(
                            fontSize: 14,
                            color: const Color(0xFF6B7280),
                          ),
                        ),
                        TextSpan(
                          text: cubit.totalQuestions.toString(),
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 14,
                            color: const Color(0xFF3B82F6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
