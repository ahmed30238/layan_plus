import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' hide DeviceType;
import '../core/component/responsive_builder.dart';
import '../core/component/responsive_widget.dart';
import '../core/utils/responsive_helper.dart';
import '../core/utils/spacing.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Responsive App',
          style: TextStyle(fontSize: 18.sp),
        ),
      ),
      body: ResponsiveBuilder(
        builder: (context, deviceType, orientation) {
          return SingleChildScrollView(
            padding: Spacing.paddingAll(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ResponsiveWidget(
                  mobile: _buildMobileLayout(),
                  tablet: _buildTabletLayout(),
                ),

                Spacing.verticalL(),

                // مثال 2: استخدام Conditional Layout
                _buildConditionalLayout(context, deviceType),

                Spacing.verticalL(),

                // مثال 3: Grid مع عدد أعمدة مختلف
                _buildResponsiveGrid(context),

                Spacing.verticalL(),

                // مثال 4: Container مع أبعاد responsive
                _buildResponsiveContainer(),

                Spacing.verticalL(),

                // مثال 5: نصوص responsive
                _buildResponsiveText(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Container(
      padding: Spacing.paddingAll(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Column(
        children: [
          Icon(Icons.phone_android, size: 48.sp),
          Spacing.verticalS(),
          Text(
            'Mobile Layout',
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Container(
      padding: Spacing.paddingAll(24),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Icon(Icons.tablet_android, size: 64.sp),
          Spacing.horizontalM(),
          Expanded(
            child: Text(
              'Tablet Layout - More Space Available',
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConditionalLayout(BuildContext context, DeviceType deviceType) {
    final columns = deviceType == DeviceType.mobile ? 1 : 2;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 1.5,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.purple.shade100,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Center(
            child: Text(
              'Item ${index + 1}',
              style: TextStyle(fontSize: 16.sp),
            ),
          ),
        );
      },
    );
  }

  Widget _buildResponsiveGrid(BuildContext context) {
    final crossAxisCount = ResponsiveHelper.getResponsiveValue(
      context,
      mobile: 2,
      tablet: 3,
      desktop: 4,
    ).toInt();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 1,
      ),
      itemCount: 6,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange.shade300, Colors.orange.shade600],
            ),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Center(
            child: Text(
              '${index + 1}',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildResponsiveContainer() {
    return Container(
      width: double.infinity,
      height: 150.h,
      padding: Spacing.paddingSymmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.pink.shade300, Colors.pink.shade600],
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withValues(alpha: 0.3),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.check_circle, size: 48.sp, color: Colors.white),
          Spacing.verticalS(),
          Text(
            'Responsive Container',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponsiveText(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Display Large',
          style: Theme.of(context).textTheme.displayLarge,
        ),
        Spacing.verticalXS(),
        Text(
          'Headline Medium',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Spacing.verticalXS(),
        Text(
          'Title Large',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Spacing.verticalXS(),
        Text(
          'Body Medium - This is a longer text to demonstrate how body text scales responsively across different device sizes.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}