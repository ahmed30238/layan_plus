import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/services/protected_image_loader.dart';
import 'package:layan_plus/models/story_page_model.dart';

class StoryPageWidget extends StatelessWidget {
  final StoryPageModel page;
  final bool isLocked;
  final VoidCallback? onLockedPressed;

  const StoryPageWidget({
    super.key,
    required this.page,
    this.isLocked = false,
    this.onLockedPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (isLocked) {
      return _buildLockedPage();
    }

    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.storyCream, AppColors.storyCreamLight],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                'الصفحة ${page.pageNumber}',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.storyBrown,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
                child: _LazyLoadedImage(
                  imageUrl: page.imageUrl1,
                  placeholderColor: AppColors.storyBeige,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
                child: _LazyLoadedImage(
                  imageUrl: page.imageUrl2,
                  placeholderColor: AppColors.storyBeige,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLockedPage() {
    return RepaintBoundary(
      child: GestureDetector(
        onTap: onLockedPressed,
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primary,
                AppColors.primaryDark,
              ],
            ),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  'الصفحة ${page.pageNumber}',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.lock_rounded,
                          size: 48,
                          color: AppColors.accent,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'هذه الصفحة مقفلة',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'اضغط للاشتراك',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}

class _LazyLoadedImage extends StatefulWidget {
  final String imageUrl;
  final Color placeholderColor;

  const _LazyLoadedImage({
    required this.imageUrl,
    required this.placeholderColor,
  });

  @override
  State<_LazyLoadedImage> createState() => _LazyLoadedImageState();
}

class _LazyLoadedImageState extends State<_LazyLoadedImage> {
  final ProtectedImageLoader _loader = ProtectedImageLoader();
  Uint8List? _imageBytes;
  bool _isLoading = true;
  bool _isLocked = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  @override
  void didUpdateWidget(covariant _LazyLoadedImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _loadImage();
    }
  }

  Future<void> _loadImage() async {
    if (widget.imageUrl.isEmpty) {
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final cached = _loader.getCached(widget.imageUrl);
      if (cached != null) {
        _handleResponse(cached);
        return;
      }

      final response = await _loader.loadImage(widget.imageUrl);
      if (mounted) {
        _handleResponse(response);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  void _handleResponse(ImageLoadResponse response) {
    setState(() {
      if (response.isSuccess && response.bytes != null) {
        _imageBytes = response.bytes;
        _isLoading = false;
      } else if (response.isSubscriptionRequired) {
        _isLocked = true;
        _isLoading = false;
      } else {
        _hasError = true;
        _isLoading = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return _buildPlaceholder();
    }

    if (_isLocked) {
      return _buildLockedImage();
    }

    if (_hasError || _imageBytes == null) {
      return _buildErrorWidget();
    }

    return RepaintBoundary(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.memory(
          _imageBytes!,
          fit: BoxFit.cover,
          width: double.infinity,
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      decoration: BoxDecoration(
        color: widget.placeholderColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: CircularProgressIndicator(
          color: AppColors.storyOrange,
          strokeWidth: 3,
        ),
      ),
    );
  }

  Widget _buildLockedImage() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.lock_rounded,
              size: 40,
              color: AppColors.accent,
            ),
            const SizedBox(height: 8),
            Text(
              'مقفل',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      decoration: BoxDecoration(
        color: widget.placeholderColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Icon(
          Icons.image_not_supported_rounded,
          size: 48,
          color: AppColors.storyOrangeLight,
        ),
      ),
    );
  }
}
