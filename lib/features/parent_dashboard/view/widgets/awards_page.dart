import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/features/parent_dashboard/view/widgets/add_child_pop_up.dart';
import 'package:layan_plus/features/parent_dashboard/view_model/states/children_state.dart';
import 'package:layan_plus/core/lang/app_localizations.dart';
import 'package:layan_plus/core/utils/responsive_helper.dart';
import 'package:layan_plus/core/theme/text_styles.dart';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

class ManageChildrenScreen extends StatefulWidget {
  const ManageChildrenScreen({super.key});

  @override
  State<ManageChildrenScreen> createState() => _ManageChildrenScreenState();
}

class _ManageChildrenScreenState extends State<ManageChildrenScreen> {
  late AppLocalizations _loc;

  @override
  void initState() {
    super.initState();
    context.read<ChildrenCubit>().getChildren();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loc = AppLocalizations.of(context)!;
  }

  @override
  Widget build(BuildContext context) {
    _loc = AppLocalizations.of(context)!;
    return BlocConsumer<ChildrenCubit, ChildrenState>(
      listener: (context, state) {
        if (state is ChildDeletingError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        } else if (state is ChildDeleted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(_loc.childDeletedSuccessfully),
              backgroundColor: Colors.green,
            ),
          );
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            _BackgroundBlur(),
            SafeArea(
              child: Column(
                children: [
                  _Header(),
                  Expanded(child: _buildChildrenList(state)),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildChildrenList(ChildrenState state) {
    if (state is ChildrenLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state is ChildrenError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              state.message,
              style: MainTextStyle.regularTextStyle(
                fontSize: 14,
                color: Colors.red,
              ),
            ),
            16.verticalSpace,
            ElevatedButton(
              onPressed: () => context.read<ChildrenCubit>().getChildren(),
              child: Text(_loc.retry),
            ),
          ],
        ),
      );
    }

    if (state is ChildrenLoaded) {
      final children = state.children;

      if (children.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _loc.noChildren,
                style: MainTextStyle.regularTextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              24.verticalSpace,
              _AddChildButton(),
            ],
          ),
        );
      }

      return SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.getResponsiveValue(
            context,
            mobile: 20,
            tablet: 32,
          ).w,
        ),
        child: Column(
          children: [
            SizedBox(
              height: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 20,
                tablet: 24,
              ).h,
            ),
            _TitleSection(),
            SizedBox(
              height: ResponsiveHelper.getResponsiveValue(
                context,
                mobile: 24,
                tablet: 32,
              ).h,
            ),
            ...children.asMap().entries.map((entry) {
              final index = entry.key;
              final child = entry.value;
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == children.length - 1 ? 24 : 20,
                ).h,
                child: _ChildCard(
                  childData: child,
                  onDelete: () {
                    if (child.isDefaultChild == true) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(_loc.cannotDeleteDefaultProfile),
                          backgroundColor: Colors.red,
                        ),
                      );
                    } else {
                      _showDeleteConfirmation(
                        context,
                        child.id.toString(),
                        child.name,
                      );
                    }
                  },
                ),
              );
            }),
            _AddChildButton(),
            120.verticalSpace,
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }

  void _showDeleteConfirmation(
    BuildContext context,
    String childId,
    String childName,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(_loc.deleteChild),
        content: Text(_loc.confirmDeleteChild(childName)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(_loc.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<ChildrenCubit>().deleteChild(childId);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(_loc.delete),
          ),
        ],
      ),
    );
  }
}

// ===================== Components =====================

class _BackgroundBlur extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -80.h,
          right: -40.w,
          child: _Glow(96, const Color(0x332563EB)),
        ),
        Positioned(
          bottom: 200.h,
          left: -60.w,
          child: _Glow(80, const Color(0x221E40AF)),
        ),
        Positioned(
          top: 350.h,
          right: 120.w,
          child: _Glow(64, const Color(0x22155E75)),
        ),
      ],
    );
  }
}

class _Glow extends StatelessWidget {
  final double size;
  final Color color;

  const _Glow(this.size, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size.w,
      height: size.w,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Padding(
      padding: EdgeInsets.fromLTRB(24.w, 24.h, 24.w, 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _IconGlass(Icons.menu),
          Text(
            loc.familyManagement,
            style: MainTextStyle.boldTextStyle(
              fontSize: 18,
              color: Colors.white,
            ),
          ),
          Stack(
            children: [
              _IconGlass(Icons.notifications),
              Positioned(
                top: 10.h,
                left: 10.w,
                child: Container(
                  width: 8.w,
                  height: 8.w,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IconGlass extends StatelessWidget {
  final IconData icon;

  const _IconGlass(this.icon);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}

class _TitleSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Column(
      children: [
        Text(
          loc.manageRewards,
          style: MainTextStyle.boldTextStyle(fontSize: 22, color: Colors.white),
        ),
        8.verticalSpace,
        Text(
          loc.setGoals,
          style: MainTextStyle.regularTextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}

class _ChildCard extends StatelessWidget {
  final ChildData childData;
  final VoidCallback onDelete;

  const _ChildCard({required this.childData, required this.onDelete});

  String get name => childData.name;
  String get age => childData.age ?? '';
  String get avatar => childData.avatar ?? '';
  String get level => childData.level?.toString() ?? '1';
  String get current => childData.points?.toString() ?? '0';
  String get total => childData.targetPoints?.toString() ?? '0';
  String get reward => childData.rewardName ?? '';
  double get progress => childData.progress;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ActionBtn(
                        icon: Icons.delete,
                        color: Colors.red,
                        onDelete: onDelete,
                      ),
                      SizedBox(height: 8.h),
                      _ActionBtn(
                        icon: Icons.edit,
                        color: Colors.white,
                        onDelete: () {},
                      ),
                    ],
                  ),
                  Spacer(),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            name,
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 20,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            age,
                            style: MainTextStyle.regularTextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      12.horizontalSpace,
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16.r),
                            child: SafeNetworkImage(
                              url: avatar,
                              width: 64.w,
                              height: 64.w,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned(
                            bottom: -4,
                            left: -4,
                            child: Container(
                              width: 24.w,
                              height: 24.w,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFC107),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                level,
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              16.verticalSpace,
              _ProgressSection(
                progress: progress,
                current: current,
                total: total,
                reward: reward,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onDelete;

  const _ActionBtn({
    required this.icon,
    required this.color,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: onDelete,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Icon(icon, size: 14.sp, color: color),
            4.horizontalSpace,
            Text(
              icon == Icons.delete ? loc.delete : loc.edit,
              style: MainTextStyle.boldTextStyle(fontSize: 11, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressSection extends StatelessWidget {
  final double progress;
  final String current, total, reward;

  const _ProgressSection({
    required this.progress,
    required this.current,
    required this.total,
    required this.reward,
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    loc.currentProgress,
                    style: MainTextStyle.regularTextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    '$current / $total',
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  if (reward.isNotEmpty) ...[
                    Icon(
                      reward.isNotEmpty ? Icons.card_giftcard : Icons.star,
                      color: const Color(0xFFFFC107),
                      size: 16.sp,
                    ),
                    4.horizontalSpace,
                    Text(
                      reward,
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 12,
                        color: const Color(0xFFFFC107),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
          12.verticalSpace,
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6.h,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              valueColor: const AlwaysStoppedAnimation(Color(0xFFFFC107)),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddChildButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return InkWell(
      onTap: () => AddChildPopup.show(context),
      child: Container(
        height: 80.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.15),
            width: 2,
          ),
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFC107),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Color(0xFF0A192F)),
              ),
              12.horizontalSpace,
              Text(
                loc.addAnotherChild,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
