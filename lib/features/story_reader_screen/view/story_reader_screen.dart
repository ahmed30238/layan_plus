import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../quiz_overlay/view/quiz_overlay.dart';

class StoryReaderScreen extends StatefulWidget {
  const StoryReaderScreen({super.key});

  @override
  State<StoryReaderScreen> createState() => _StoryReaderScreenState();
}

class _StoryReaderScreenState extends State<StoryReaderScreen> {
  bool _showQuiz = false;
  bool _isPlaying = true;
  double _progress = 0.45;
  final int _currentStoryIndex = 0;

  // Story data
  final List<Map<String, dynamic>> _stories = [
    {
      'leftImage':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuC1lIPmBmkI6-qXZnWaLrmzAONTovSthp2b3zMZBqrsYeSbUuuAcluk1brCEWoBVzoj65x8tFEnw8g60K5HXEAKKS1IOjYpTsgJxdPvabULvEWq9hNqSoBu1Sg3u01sPpOxgDUVA_5gnsmimUEKhs4vn9oaidU3f5Iee0mqx1Ly_vC3wF6IDXg5KpzHgs3Bgn8qX0ajLqprY3_QxxQ99wTr-fT2F9VUohlyRvtHdKyQWyAfAnYvQcqkzLA-9-mXgu8EoJzLMffOcio',
      'leftText':
          'بحث النبي ﷺ عن السلام بعيداً عن ضجيج المدينة، فكان يتأمل في ملكوت السماوات والأرض.',
      'leftIcon': Icons.auto_stories,
      'rightImage':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuBLnj0kxlWyfOdARsUU5LWIwLifHBAYSmzNFwTCltky6UMyOe8UXjUWvKekSCkJWT4nf9njbl4Dz1Y6VimWVsH9iBGzon8FfcYjT-hTAab3E-ET7MZjiQ3_cLTi_6yR0t9HdVilkvVaoe6huoV9pBvcg93dgrDevWpvZ0GSuSf1SBjac0CtIz2z2xUUy1IMxdZ1gAqM0UedldihbCQW5SHhkiQlHQvyxU8nXNpzww6ZYLQ4r-hr4ckivCTKMbgOSfcipc39R8RoK-g',
      'rightText':
          'كانت ليلة هادئة في الصحراء. كانت النجوم تلمع أكثر من أي وقت مضى. شعر عبد المطلب بأن شيئاً عظيماً سيحدث.',
      'rightIcon': Icons.volume_up,
    },
  ];

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  void _showQuizOverlay() {
    setState(() {
      _showQuiz = true;
    });
  }

  void _hideQuizOverlay() {
    setState(() {
      _showQuiz = false;
    });
  }

  @override
  void initState() {
    super.initState();
    // Automatically show quiz after 3 seconds for demonstration
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        _showQuizOverlay();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main Story Reader Content
          SafeArea(
            child: Column(
              children: [
                // Glass Header
                GlassHeader(
                  storyTitle: 'قصة الغار',
                  onSettingsPressed: () {},
                  onLogoutPressed: () {
                    context.pop();
                  },
                ),

                // Story Content
                Expanded(
                  child: Stack(
                    children: [
                      // Dual panel story display
                      Row(
                        children: [
                          // Right Panel
                          Expanded(
                            child: StoryPanel(
                              imageUrl:
                                  _stories[_currentStoryIndex]['rightImage'],
                              text: _stories[_currentStoryIndex]['rightText'],
                              icon: _stories[_currentStoryIndex]['rightIcon'],
                              isLeft: false,
                              overlayOpacity: 0.1,
                            ),
                          ),

                          // Divider
                          Container(
                            width: 1.w,
                            color: Colors.white.withValues(alpha: 0.1),
                          ),

                          // Left Panel
                          Expanded(
                            child: StoryPanel(
                              imageUrl:
                                  _stories[_currentStoryIndex]['leftImage'],
                              text: _stories[_currentStoryIndex]['leftText'],
                              icon: _stories[_currentStoryIndex]['leftIcon'],
                              isLeft: true,
                              overlayOpacity: 0.2,
                            ),
                          ),
                        ],
                      ),

                      // Navigation Arrows
                      Positioned(
                        left: 24.w,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _buildNavButton(Icons.chevron_left, () {}),
                        ),
                      ),

                      Positioned(
                        right: 24.w,
                        top: 0,
                        bottom: 0,
                        child: Center(
                          child: _buildNavButton(Icons.chevron_right, () {}),
                        ),
                      ),
                    ],
                  ),
                ),

                // Glass Footer with Audio Controls
                GlassFooter(
                  isPlaying: _isPlaying,
                  progress: _progress,
                  currentTime: '03:15',
                  totalTime: '05:00',
                  onPlayPausePressed: _togglePlayPause,
                  onProgressChanged: (value) {
                    setState(() {
                      _progress = value;
                    });
                  },
                  onNextPressed: () {},
                  onPreviousPressed: () {},
                  isReadAloudEnabled: true,
                  onReadAloudToggled: (value) {},
                ),
              ],
            ),
          ),

          // Quiz Overlay Modal
          if (_showQuiz)
            QuizOverlay(
              onDismiss: _hideQuizOverlay,
              question: 'لماذا ذهب النبي ﷺ إلى غار حراء؟',
              options: ['للنوم والراحة', 'للتفكر والدعاء', 'للاختباء من المطر'],
              correctAnswerIndex: 1,
            ),
        ],
      ),
    );
  }

  Widget _buildNavButton(IconData icon, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            width: 56.w,
            height: 56.h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(28.r),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Icon(icon, size: 32.sp, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

class GlassHeader extends StatelessWidget {
  final String storyTitle;
  final VoidCallback onSettingsPressed;
  final VoidCallback onLogoutPressed;

  const GlassHeader({
    super.key,
    required this.storyTitle,
    required this.onSettingsPressed,
    required this.onLogoutPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black.withValues(alpha: 0.4), Colors.transparent],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Right side - Settings and Story Title
          Row(
            children: [
              _buildGlassIconButton(
                icon: Icons.settings,
                onPressed: onSettingsPressed,
              ),
              SizedBox(width: 16.w),
              _buildStoryIndicator(),
            ],
          ),

          // Left side - Logo and Logout
          Row(
            children: [
              Text(
                'Layan+',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: 16.w),
              _buildLogoutButton(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGlassIconButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Icon(icon, size: 20.sp, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildStoryIndicator() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 8.w,
                height: 8.h,
                decoration: BoxDecoration(
                  color: const Color(0xFF4ADE80), // Green-400
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                storyTitle,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return GestureDetector(
      onTap: onLogoutPressed,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Text(
                  'خروج',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(Icons.logout, size: 16.sp, color: Colors.white),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StoryPanel extends StatelessWidget {
  final String imageUrl;
  final String text;
  final IconData icon;
  final bool isLeft;
  final double overlayOpacity;

  const StoryPanel({
    super.key,
    required this.imageUrl,
    required this.text,
    required this.icon,
    required this.isLeft,
    this.overlayOpacity = 0.2,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        Positioned.fill(
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(color: const Color(0xFF1a1a1a));
            },
          ),
        ),

        // Dark Overlay
        Positioned.fill(
          child: Container(
            color: Colors.black.withValues(alpha: overlayOpacity),
          ),
        ),

        // Story Bubble - تم تعديله ليكون داخل الحدود
        Align(
          alignment: isLeft ? Alignment.topCenter : Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.only(
              top: isLeft ? MediaQuery.of(context).size.height * 0.25 : 0,
              bottom: isLeft ? 0 : MediaQuery.of(context).size.height * 0.25,
              left: isLeft ? 48.w : 32.w,
              right: isLeft ? 32.w : 48.w,
            ),
            child: _buildStoryBubble(),
          ),
        ),
      ],
    );
  }

  Widget _buildStoryBubble() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Main bubble container
        ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: isLeft ? Radius.zero : Radius.circular(24.r),
            bottomLeft: Radius.circular(24.r),
            bottomRight: Radius.circular(24.r),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Container(
              constraints: BoxConstraints(
                maxWidth: 400.w, // تحديد عرض أقصى
              ),
              padding: EdgeInsets.all(24.w),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.9),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24.r),
                  topRight: isLeft ? Radius.zero : Radius.circular(24.r),
                  bottomLeft: Radius.circular(24.r),
                  bottomRight: Radius.circular(24.r),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                // إضافة ScrollView للنصوص الطويلة
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 18.sp,
                    height: 1.8,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF1a202c),
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
            ),
          ),
        ),

        // Icon badge
        Positioned(
          top: -12.h,
          left: isLeft ? -12.w : null,
          right: isLeft ? null : -12.w,
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: const Color(0xFFFACC15),
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFACC15).withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, size: 20.sp, color: const Color(0xFF061715)),
          ),
        ),
      ],
    );
  }
}

class GlassFooter extends StatelessWidget {
  final bool isPlaying;
  final double progress;
  final String currentTime;
  final String totalTime;
  final VoidCallback onPlayPausePressed;
  final Function(double) onProgressChanged;
  final VoidCallback onNextPressed;
  final VoidCallback onPreviousPressed;
  final bool isReadAloudEnabled;
  final Function(bool) onReadAloudToggled;

  const GlassFooter({
    super.key,
    required this.isPlaying,
    required this.progress,
    required this.currentTime,
    required this.totalTime,
    required this.onPlayPausePressed,
    required this.onProgressChanged,
    required this.onNextPressed,
    required this.onPreviousPressed,
    required this.isReadAloudEnabled,
    required this.onReadAloudToggled,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(24.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32.r),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h), // تقليل الـ horizontal padding
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(32.r),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                // Volume and Speed with Read Aloud
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Volume and Speed
                    Row(
                      children: [
                        Icon(Icons.volume_up, size: 20.sp, color: Colors.white), // تصغير الحجم
                        SizedBox(width: 8.w), // تقليل المسافة
                        Text(
                          '1x',
                          style: TextStyle(
                            fontSize: 11.sp, // تصغير الخط
                            color: Colors.white.withValues(alpha: 0.6),
                          ),
                        ),
                      ],
                    ),

                    // Read Aloud Toggle
                    Row(
                      children: [
                        Text(
                          'اقرأ لي',
                          style: TextStyle(
                            fontSize: 13.sp, // تصغير الخط
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 8.w), // تقليل المسافة
                        _buildToggleSwitch(),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 16.h), // إضافة مسافة بين الصفين

                // Progress Bar and Controls
                Row(
                  children: [
                    // Current Time
                    SizedBox(
                      width: 45.w, // تحديد عرض ثابت
                      child: Text(
                        currentTime,
                        style: TextStyle(
                          fontSize: 11.sp, // تصغير الخط
                          color: Colors.white.withValues(alpha: 0.6),
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),

                    SizedBox(width: 8.w), // تقليل المسافة

                    // Progress Bar
                    Expanded(
                      child: Stack(
                        alignment: Alignment.centerLeft,
                        children: [
                          // Background track
                          Container(
                            height: 5.h, // تصغير الارتفاع
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(3.r),
                            ),
                          ),
                          // Progress track
                          FractionallySizedBox(
                            widthFactor: progress,
                            alignment: Alignment.centerLeft,
                            child: Container(
                              height: 5.h, // تصغير الارتفاع
                              decoration: BoxDecoration(
                                color: const Color(0xFFFACC15),
                                borderRadius: BorderRadius.circular(3.r),
                              ),
                            ),
                          ),
                          // Slider
                          SliderTheme(
                            data: SliderThemeData(
                              trackHeight: 5.h, // تصغير الارتفاع
                              thumbShape: RoundSliderThumbShape(
                                enabledThumbRadius: 7.r, // تصغير الحجم
                              ),
                              overlayShape: RoundSliderOverlayShape(
                                overlayRadius: 14.r, // تصغير الحجم
                              ),
                              activeTrackColor: Colors.transparent,
                              inactiveTrackColor: Colors.transparent,
                              thumbColor: const Color(0xFFFACC15),
                              overlayColor: const Color(0xFFFACC15).withValues(alpha: 0.2),
                            ),
                            child: Slider(
                              value: progress,
                              onChanged: onProgressChanged,
                              min: 0,
                              max: 1,
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 8.w), // تقليل المسافة

                    // Total Time
                    SizedBox(
                      width: 45.w, // تحديد عرض ثابت
                      child: Text(
                        totalTime,
                        style: TextStyle(
                          fontSize: 11.sp, // تصغير الخط
                          color: Colors.white.withValues(alpha: 0.6),
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),

                    SizedBox(width: 12.w),

                    // Playback Controls
                    Row(
                      children: [
                        // Previous
                        GestureDetector(
                          onTap: onPreviousPressed,
                          child: Icon(
                            Icons.skip_previous,
                            size: 24.sp, // تصغير الحجم
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                        ),

                        SizedBox(width: 8.w), // تقليل المسافة

                        // Play/Pause
                        GestureDetector(
                          onTap: onPlayPausePressed,
                          child: Container(
                            width: 40.w, // تصغير الحجم
                            height: 40.h, // تصغير الحجم
                            decoration: BoxDecoration(
                              color: const Color(0xFFFACC15),
                              borderRadius: BorderRadius.circular(20.r),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFFACC15).withValues(alpha: 0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Icon(
                              isPlaying ? Icons.pause : Icons.play_arrow,
                              size: 24.sp, // تصغير الحجم
                              color: const Color(0xFF061715),
                            ),
                          ),
                        ),

                        SizedBox(width: 8.w), // تقليل المسافة

                        // Next
                        GestureDetector(
                          onTap: onNextPressed,
                          child: Icon(
                            Icons.skip_next,
                            size: 24.sp, // تصغير الحجم
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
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

  Widget _buildToggleSwitch() {
    return GestureDetector(
      onTap: () => onReadAloudToggled(!isReadAloudEnabled),
      child: Container(
        width: 40.w, // تصغير الحجم
        height: 22.h, // تصغير الحجم
        decoration: BoxDecoration(
          color: isReadAloudEnabled
              ? const Color(0xFFFACC15)
              : Colors.white.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(11.r),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          alignment: isReadAloudEnabled
              ? Alignment.centerLeft
              : Alignment.centerRight,
          child: Container(
            width: 18.w, // تصغير الحجم
            height: 18.h, // تصغير الحجم
            margin: EdgeInsets.symmetric(horizontal: 2.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9.r),
            ),
          ),
        ),
      ),
    );
  }
}
