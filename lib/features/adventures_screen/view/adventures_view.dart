import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdventureScreen extends StatelessWidget {
  const AdventureScreen({super.key});

  // === COLORS (EXACT) ===
  static const bg = Color(0xFF0B1120);
  static const primary = Color(0xFFFBBF24);
  static const accentBlue = Color(0xFF2563EB);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: bg,
        body: Stack(
          children: [
            // ================= CONTENT =================
            SingleChildScrollView(
              padding: EdgeInsets.only(bottom: 140.h),
              child: Column(
                children: [
                  SizedBox(height: 96.h),

                  // ===== SEARCH BAR =====
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Container(
                      height: 56.h,
                      padding: EdgeInsets.only(right: 16.w),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(30, 41, 59, .4),
                        borderRadius: BorderRadius.circular(32.r),
                        border: Border.all(
                          color: const Color.fromRGBO(255, 255, 255, .08),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search,
                              color: Colors.white54),
                          SizedBox(width: 12.w),
                          Text(
                            "ابحث عن قصص، عوالم، أو شارات...",
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: Colors.white38,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // ===== TITLE =====
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment.bottomCenter,
                          children: [
                            Text(
                              "اختر مغامرتك",
                              style: TextStyle(
                                fontSize: 30.sp,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Positioned(
                              bottom: 6.h,
                              child: Container(
                                width: 140.w,
                                height: 8.h,
                                decoration: BoxDecoration(
                                  color: primary.withOpacity(.2),
                                  borderRadius: BorderRadius.circular(100),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          "Choose Your Adventure",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            color: primary.withOpacity(.9),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Text(
                          "انطلق في رحلة عبر المعرفة. اختر بوابة للبدء في استكشاف التاريخ العريق والتعاليم السامية.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12.sp,
                            height: 1.6,
                            color: Colors.white54,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 32.h),

                  // ===== CARD =====
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32.r),
                      child: Stack(
                        children: [
                          SizedBox(
                            height: 320.h,
                            width: double.infinity,
                            child: Image.network(
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuD3AaWhtgbPq5ncmnXIMc2xLX0z4h5D7SuwL4KE4vzsGTJ58BVnqM3dYty6GsQTHZWIeYrbwUMcCZAHwU4vl9JD-bK6O4S5fCO-CJ87IVqEvVCO-sfXoAHR0iKyGaBt8LHIoLxJRgrOh5TtWZavhy43GQSo1h-scdXfGv6y4ieNdN1-xxa2KaVrYLxGTJ9NB_mt96d-Hc6_gE9xMquMznq-y-lQAUEG25f0snLEeTXnKrnU8rNL8Kr-R-uEnAXbfBaG5pZMnp_Xq74",
                              fit: BoxFit.cover,
                            ),
                          ),

                          // gradient
                          Container(
                            height: 320.h,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Color.fromRGBO(0, 0, 0, .6),
                                  Colors.transparent
                                ],
                              ),
                            ),
                          ),

                          // glass overlay
                          Positioned(
                            bottom: 16.h,
                            left: 16.w,
                            right: 16.w,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24.r),
                              child: BackdropFilter(
                                filter:
                                ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                                child: Container(
                                  padding: EdgeInsets.all(16.w),
                                  decoration: BoxDecoration(
                                    color: const Color.fromRGBO(
                                        15, 23, 42, .65),
                                    borderRadius:
                                    BorderRadius.circular(24.r),
                                    border: Border.all(
                                      color: const Color.fromRGBO(
                                          255, 255, 255, .12),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "الآداب والأخلاق",
                                        style: TextStyle(
                                          fontSize: 20.sp,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      Text(
                                        "MANNERS",
                                        style: TextStyle(
                                          fontSize: 10.sp,
                                          letterSpacing: 1.5,
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 12.h),
                                      ClipRRect(
                                        borderRadius:
                                        BorderRadius.circular(8.r),
                                        child: LinearProgressIndicator(
                                          value: .05,
                                          minHeight: 6.h,
                                          backgroundColor:
                                          Colors.white12,
                                          color: primary,
                                        ),
                                      ),
                                      SizedBox(height: 6.h),
                                      Text(
                                        "5% مكتمل",
                                        style: TextStyle(
                                          fontSize: 11.sp,
                                          color: primary,
                                          fontWeight: FontWeight.bold,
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
                    ),
                  ),
                ],
              ),
            ),

            // ================= HEADER =================
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    height: 96.h,
                    padding:
                    EdgeInsets.only(top: 44.h, left: 24.w, right: 24.w),
                    decoration: BoxDecoration(
                      color: bg.withOpacity(.8),
                      border: const Border(
                        bottom:
                        BorderSide(color: Color.fromRGBO(255, 255, 255, .05)),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 22.r,
                              backgroundImage: const NetworkImage(
                                "https://lh3.googleusercontent.com/aida-public/AB6AXuAbkZ_wXmRdHHQfM4UcrDMgUrUF7x7_u1w2NurbIO_1Hvpnk1WqYmCCsudxw7HwjykK5j4ukM783m5mYgCXge-6Erf6hjHbjJyjjL-uy1McNBmsQB1ga6OkL95bypeUSEQ3Oh58nSo1y45yDLFUo_UaW27AaqdXt5v4kGsKsdPWQjeKeO8Koq6gEWUazyIIx8mxp6CZHbSknQEFKfB2w2z74S73juNPp2p86-52IsXzGWimp7eSH0KrKLcZOx3IuB78cpPbmSyWPnY",
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Text("مرحباً يا بطل",
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.white60)),
                                Text("زيد",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 8.h),
                          decoration: BoxDecoration(
                            color:
                            const Color.fromRGBO(30, 41, 59, .6),
                            borderRadius: BorderRadius.circular(32.r),
                            border: Border.all(
                                color: const Color.fromRGBO(
                                    255, 255, 255, .1)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.monetization_on,
                                  color: primary, size: 18.sp),
                              SizedBox(width: 6.w),
                              const Text("1,250",
                                  style:
                                  TextStyle(fontWeight: FontWeight.bold)),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
