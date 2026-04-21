import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:ui';
import 'package:layan_plus/core/widgets/safe_network_image.dart';

class PrintableScreens extends StatefulWidget {
  const PrintableScreens({super.key});

  @override
  State<PrintableScreens> createState() => _PrintableScreensState();
}

class _PrintableScreensState extends State<PrintableScreens> {
  int selectedCategoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0.8, -0.8),
              radius: 1.5.r,
              colors: [const Color(0xFF1A2E5A), const Color(0xFF040B1C)],
            ),
          ),
          child: Stack(
            children: [
              Column(
                children: [
                  _buildHeader(),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 24.h),
                            _buildTitle(),
                            SizedBox(height: 32.h),
                            _buildCategories(),
                            SizedBox(height: 32.h),
                            _buildPrintablesGrid(),
                            SizedBox(height: 120.h),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(24.r),
        bottomRight: Radius.circular(24.r),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24.r),
              bottomRight: Radius.circular(24.r),
            ),
          ),
          padding: EdgeInsets.fromLTRB(20.w, 40.h, 20.w, 20.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      Container(
                        width: 40.r,
                        height: 40.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2),
                          ),
                        ),
                        child: ClipOval(
                          child: SafeNetworkImage(
                            url:
                                'https://lh3.googleusercontent.com/aida-public/AB6AXuCuFSvo-h1uBh-io4SAoUbRSMKU6AQGnRijFVmMFC7NZObt9cen1P0QsJM6Bp55uh5j19Bk2SLAOk2jRLMsYOeif_4EqhF-rMcbSw3GCkyTpKrqYOxMcODUgaF8Yim4yVX3T2yaW4dQuT8vYhZ64WTXuA6h9pPHLMAmO68kpY0MU5Pk4h42J6r3rgNnez72OoMocDwzqk1-qZGSmMM1ZK9rsmVf3mV0PqAzrRfWYG-4CXedXey1-35HJTt0zTNiypdjyQn57PcCPHs',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 12.r,
                          height: 12.r,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF040B1C),
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'زيد',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'مستكشف',
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.monetization_on,
                              color: const Color(0xFFFFD60A),
                              size: 18.sp,
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              '1,250',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: const Color(0xFFFFD60A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20.r),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                      child: Container(
                        width: 40.r,
                        height: 40.r,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Icon(
                          Icons.search,
                          color: Colors.white.withValues(alpha: 0.8),
                          size: 20.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'المطبوعات والتلوين',
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFFFFD60A),
              ),
            ),
            SizedBox(width: 8.w),
            Icon(Icons.print, color: const Color(0xFFFFD60A), size: 28.sp),
          ],
        ),
        SizedBox(height: 12.h),
        SizedBox(
          width: 320.w,
          child: Text(
            'حول وقت الشاشة إلى نشاط إبداعي ملموس. اطبع، لون، وتعلم مع مكتبتنا المتجددة.',
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.white.withValues(alpha: 0.7),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategories() {
    final categories = [
      {'icon': Icons.grid_view, 'label': 'الكل'},
      {'icon': Icons.palette, 'label': 'تلوين'},
      {'icon': Icons.extension, 'label': 'أنشطة'},
      {'icon': Icons.auto_stories, 'label': 'قصص'},
    ];

    return SizedBox(
      height: 44.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final isSelected = selectedCategoryIndex == index;
          return Padding(
            padding: EdgeInsets.only(left: 12.w),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedCategoryIndex = index;
                });
              },
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFFFD60A)
                      : Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: isSelected
                        ? Colors.transparent
                        : Colors.white.withValues(alpha: 0.12),
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: const Color(
                              0xFFFFD60A,
                            ).withValues(alpha: 0.3),
                            blurRadius: 15,
                          ),
                        ]
                      : null,
                ),
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: Row(
                  children: [
                    Icon(
                      categories[index]['icon'] as IconData,
                      color: isSelected
                          ? const Color(0xFF040B1C)
                          : Colors.white.withValues(alpha: 0.4),
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      categories[index]['label'] as String,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: isSelected
                            ? FontWeight.w800
                            : FontWeight.bold,
                        color: isSelected
                            ? const Color(0xFF040B1C)
                            : Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPrintablesGrid() {
    final printables = [
      {
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCQea7zzWMvNjjGZ30aCHcLQBPb4AsDUOxeSxsrOyTK3RZDTBTmKJXn4__nO4KCRmcKQPH-e9TwjpDCnTnQTsabAd11RWJyI7oyrADnMlKQJYCfwpC8WDnc6S5XWosxVPTBYsvNgcpZJgJKAwvupyJQKl5B9oQ_QNQVhXacpcSGgpdOKgKJFG7cEkONbfpCzOneNjXl33Xjg_lPGVJ6l1roQanS-AVqnW1KOcFTqzLtxKZnsUvB7jy1Eg42KtQWgGM5aJ2gVS0E6Es',
        'category': 'آداب',
        'categoryColor': const Color(0xFFFFD60A),
        'title': 'أوراق عمل: الصلاة',
        'subtitle': 'جدول متابعة الصلاة',
        'size': '4 MB',
        'fileType': 'PDF',
        'fileIcon': Icons.picture_as_pdf,
        'fileIconColor': Colors.red,
      },
      {
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDhUg-yb0lVkAYgpLpIibgcpN7XFh87-U8cefzaUr-ZbQT7IRDg-yLd_KnJb8MzTcyqSpZSPKOOqxRcgjivQZ6rAO1yg3sVy-nzv3uJXoO40UFl-Gwd-F0vxdjaYvlC4DFO6tx1ng-n_ZMkA8Gg6QvDHsficDVkFTnhNDDTNhO8PlOkQzPM81tlKUyNYKb5SwZfdMgznbl5CvIgqoSoJYJ_hJ7Tcb-__oU4yGs5ZLx99N3pv4Ap7ybTa-GG6pt_VTKBNqBiqE00W6k',
        'category': 'تاريخ',
        'categoryColor': Colors.blue,
        'title': 'متاهة الصحراء',
        'subtitle': 'لعبة وألغاز للأطفال',
        'size': '1 MB',
        'fileType': 'PDF',
        'fileIcon': Icons.picture_as_pdf,
        'fileIconColor': Colors.red,
      },
      {
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuAv71YbALtp1RVCwHZRYmFz3TByFVKlPBDR-uYD2WKqnC-JG5F5ePLcPasITuCNgUcQc2WO275qakOyUvV9GIPYO9P3n4Uc9CAOwFIEWDAaBLnTWNfocRkLiX2knYf-OLuBE8JjPVjOJtHfyJ8G2STWYg9H_1mxLiW1VYmWcP3l2RXVu_QHnxbBvzTz65Tnk6CAJC2W1tYpCcILTbttwEiNKARhFA_p-us_fLOYnpFykHe9tpnmQg5_PltKtDm3BjQuhSHMBTtPHhk',
        'category': 'علوم',
        'categoryColor': Colors.green,
        'title': 'تلوين الغابة',
        'subtitle': 'تعرف على النباتات',
        'size': '2.4 MB',
        'fileType': 'JPG',
        'fileIcon': Icons.image,
        'fileIconColor': Colors.blue,
      },
      {
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDgj7E0__vFSUpaIALRXVhs5jWAtqfGdIdhCofSBud1oyhrWIe5miQcUYZ6vCICnIhf97HA3iGMexoyBJzLh_li_kkD-_5ufqUW3-wUIqx2Wn6EJsS0ghYawbLxAez7AYtu52PW3zt83731TrlAzn_2wX918Lfcd0z0GcikA7TIJiUWIft2AvxC_CfEp2G6_0SQgZxTNcGDQHdmDZL51-ASSZPgWspaBPr1-GFxYRZSvxKZzpLFguBNrD4E55_3Put5dFYG7iqtmnk',
        'category': 'فضاء',
        'categoryColor': Colors.purple,
        'title': 'النظام الشمسي',
        'subtitle': 'بوستر تعليمي',
        'size': '6.2 MB',
        'fileType': 'JPG',
        'fileIcon': Icons.image,
        'fileIconColor': Colors.blue,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.65,
      ),
      itemCount: printables.length,
      itemBuilder: (context, index) {
        return _buildPrintableCard(printables[index]);
      },
    );
  }

  Widget _buildPrintableCard(Map<String, dynamic> printable) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            borderRadius: BorderRadius.circular(24.r),
          ),
          padding: EdgeInsets.all(12.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image with badge
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16.r),
                    child: AspectRatio(
                      aspectRatio: 4 / 3,
                      child: SafeNetworkImage(
                        url: printable['image'] as String,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8.h,
                    left: 8.w,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.4),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.1),
                            ),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                printable['fileIcon'] as IconData,
                                color: printable['fileIconColor'] as Color,
                                size: 12.sp,
                              ),
                              SizedBox(width: 4.w),
                              Text(
                                printable['fileType'] as String,
                                style: TextStyle(
                                  fontSize: 9.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),
              // Category badge
              Container(
                decoration: BoxDecoration(
                  color: (printable['categoryColor'] as Color).withValues(
                    alpha: 0.1,
                  ),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                child: Text(
                  printable['category'] as String,
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w800,
                    color: printable['categoryColor'] as Color,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              // Title
              Text(
                printable['title'] as String,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 2.h),
              // Subtitle
              Text(
                printable['subtitle'] as String,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: Colors.white.withValues(alpha: 0.5),
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const Spacer(),
              // Footer
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                  ),
                ),
                padding: EdgeInsets.only(top: 12.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      printable['size'] as String,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: Colors.white.withValues(alpha: 0.4),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'طباعة',
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFFFFD60A),
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.print,
                          color: const Color(0xFFFFD60A),
                          size: 16.sp,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
