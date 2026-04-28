import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/services/protected_image_loader.dart';

// ─────────────────────────────────────────────────────────────────────────────
// StoryPageWidget — one image filling the full flipbook page in portrait.
// All images are pre-loaded before this screen is shown, so LazyLoadedImage
// resolves instantly from the in-memory cache (zero loading frames).
// ─────────────────────────────────────────────────────────────────────────────
class StoryPageWidget extends StatelessWidget {
  final String imageUrl;
  final bool isLocked;
  final VoidCallback? onLockedPressed;

  const StoryPageWidget({
    super.key,
    required this.imageUrl,
    this.isLocked = false,
    this.onLockedPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (isLocked) return _buildLockedPage();

    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.storyCream, AppColors.storyCreamLight],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: LazyLoadedImage(
              imageUrl: imageUrl,
              placeholderColor: AppColors.storyBeige,
            ),
          ),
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
              colors: [AppColors.primary, AppColors.primaryDark],
            ),
          ),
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
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// LazyLoadedImage
// Checks the ProtectedImageLoader cache **synchronously** inside initState so
// pre-loaded images render on the very first frame with no loading indicator.
// ─────────────────────────────────────────────────────────────────────────────
class LazyLoadedImage extends StatefulWidget {
  final String imageUrl;
  final Color placeholderColor;

  const LazyLoadedImage({
    super.key,
    required this.imageUrl,
    required this.placeholderColor,
  });

  @override
  State<LazyLoadedImage> createState() => _LazyLoadedImageState();
}

class _LazyLoadedImageState extends State<LazyLoadedImage> {
  final ProtectedImageLoader _loader = ProtectedImageLoader();
  Uint8List? _imageBytes;
  late bool _isLoading;
  late bool _isLocked;
  late bool _hasError;

  @override
  void initState() {
    super.initState();
    _initFromCacheOrLoad();
  }

  @override
  void didUpdateWidget(covariant LazyLoadedImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _initFromCacheOrLoad();
    }
  }

  /// Tries to resolve from the in-memory cache **without** going async.
  /// If already cached the image bytes are available on the first build frame.
  void _initFromCacheOrLoad() {
    if (widget.imageUrl.isEmpty) {
      _imageBytes = null;
      _isLoading = false;
      _isLocked = false;
      _hasError = true;
      return;
    }

    final cached = _loader.getCached(widget.imageUrl);
    if (cached != null) {
      // Resolve synchronously — no setState needed, called before first build
      if (cached.isSuccess && cached.bytes != null) {
        _imageBytes = cached.bytes;
        _isLoading = false;
        _isLocked = false;
        _hasError = false;
      } else if (cached.isSubscriptionRequired) {
        _imageBytes = null;
        _isLoading = false;
        _isLocked = true;
        _hasError = false;
      } else {
        _imageBytes = null;
        _isLoading = false;
        _isLocked = false;
        _hasError = true;
      }
    } else {
      // Fallback: not yet in cache — start async load (shouldn't happen after
      // preloading, but kept as a safety net).
      _imageBytes = null;
      _isLoading = true;
      _isLocked = false;
      _hasError = false;
      _loadAsync();
    }
  }

  Future<void> _loadAsync() async {
    try {
      final response = await _loader.loadImage(widget.imageUrl);
      if (mounted) _applyResponse(response);
    } catch (_) {
      if (mounted) {
        setState(() {
          _hasError = true;
          _isLoading = false;
        });
      }
    }
  }

  void _applyResponse(ImageLoadResponse response) {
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
    if (_isLoading) return _buildPlaceholder();
    if (_isLocked) return _buildLockedImage();
    if (_hasError || _imageBytes == null) return _buildErrorWidget();

    return RepaintBoundary(
      child: Image.memory(
        _imageBytes!,
        fit: BoxFit.contain, // contain → full image visible in portrait
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      color: widget.placeholderColor,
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
      color: AppColors.primary.withValues(alpha: 0.5),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_rounded, size: 40, color: AppColors.accent),
            const SizedBox(height: 8),
            Text(
              'مقفل',
              style: TextStyle(fontSize: 14, color: AppColors.accent),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      color: widget.placeholderColor,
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
