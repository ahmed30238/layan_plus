import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/theme/app_colors.dart';
import 'package:layan_plus/core/services/protected_image_loader.dart';

bool isValidImageUrl(dynamic url) {
  if (url == null) {
    debugPrint('Invalid image URL: null');
    return false;
  }
  final urlString = url.toString();
  if (urlString.isEmpty) {
    debugPrint('Invalid image URL: empty string');
    return false;
  }
  if (urlString == 'null' || urlString == 'Null') {
    debugPrint('Invalid image URL: "$urlString"');
    return false;
  }
  try {
    final uri = Uri.parse(urlString);
    if (!uri.hasScheme || !uri.hasAuthority) {
      debugPrint('Invalid image URL: no host in "$urlString"');
      return false;
    }
    if (!uri.scheme.startsWith('http')) {
      debugPrint('Invalid image URL: invalid scheme "$urlString"');
      return false;
    }
  } catch (e) {
    debugPrint('Invalid image URL: could not parse "$urlString" - $e');
    return false;
  }
  return true;
}

DecorationImage? getSafeDecorationImage(
  dynamic url, {
  BoxFit fit = BoxFit.cover,
}) {
  if (!isValidImageUrl(url)) {
    return null;
  }
  return DecorationImage(
    image: NetworkImage(url.toString()),
    fit: fit,
    onError: (exception, stackTrace) {
      debugPrint('DecorationImage error for ${url.toString()}: $exception');
    },
  );
}

class SafeNetworkImage extends StatefulWidget {
  final dynamic url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? placeholderColor;
  final IconData? placeholderIcon;
  final Widget? customPlaceholder;
  final bool useAuthHeaders;

  const SafeNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholderColor,
    this.placeholderIcon,
    this.customPlaceholder,
    this.useAuthHeaders = false,
  });

  @override
  State<SafeNetworkImage> createState() => _SafeNetworkImageState();
}

class _SafeNetworkImageState extends State<SafeNetworkImage> {
  final ProtectedImageLoader _loader = ProtectedImageLoader();
  Uint8List? _imageBytes;
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadImage();
  }

  @override
  void didUpdateWidget(covariant SafeNetworkImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url ||
        oldWidget.useAuthHeaders != widget.useAuthHeaders) {
      _loadImage();
    }
  }

  Future<void> _loadImage() async {
    final url = widget.url?.toString();
    if (url == null || url.isEmpty) {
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
      if (!widget.useAuthHeaders) {
        // Non-protected image: we'll just use Image.network in build
        setState(() {
          _imageBytes = null;
          _isLoading = false;
        });
      } else {
        // Use ProtectedImageLoader with auth headers
        final cached = _loader.getCached(url);
        if (cached != null) {
          _handleResponse(cached);
          return;
        }

        final response = await _loader.loadImage(url);
        if (mounted) {
          _handleResponse(response);
        }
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
    if (response.isSuccess && response.bytes != null) {
      setState(() {
        _imageBytes = response.bytes;
        _isLoading = false;
      });
    } else if (response.isSubscriptionRequired) {
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    } else {
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = widget.url?.toString();

    if (!isValidImageUrl(imageUrl)) {
      return _buildPlaceholder();
    }

    if (_isLoading) {
      return _buildPlaceholder();
    }

    if (_hasError || _imageBytes == null) {
      if (!widget.useAuthHeaders) {
        Widget img = Image.network(
          imageUrl!,
          width: widget.width,
          height: widget.height,
          fit: widget.fit,
          errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return _buildPlaceholder();
          },
        );
        if (widget.borderRadius != null) {
          img = ClipRRect(borderRadius: widget.borderRadius!, child: img);
        }
        return img;
      } else {
        return _buildPlaceholder();
      }
    }

    Widget img = Image.memory(
      _imageBytes!,
      width: widget.width,
      height: widget.height,
      fit: widget.fit,
    );

    if (widget.borderRadius != null) {
      img = ClipRRect(borderRadius: widget.borderRadius!, child: img);
    }

    return img;
  }

  Widget _buildPlaceholder() {
    if (widget.customPlaceholder != null) {
      return widget.customPlaceholder!;
    }
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.placeholderColor ?? AppColors.secondary,
        borderRadius: widget.borderRadius,
      ),
      child: Center(
        child: Icon(
          widget.placeholderIcon ?? Icons.image_outlined,
          size: 40.sp,
          color: AppColors.accent.withValues(alpha: 0.5),
        ),
      ),
    );
  }
}

class SafeBoxDecoration extends StatelessWidget {
  final dynamic url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? placeholderColor;
  final EdgeInsetsGeometry? padding;

  const SafeBoxDecoration({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholderColor,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final decorationImage = getSafeDecorationImage(url, fit: fit);

    Widget child;
    if (decorationImage != null) {
      child = Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          image: decorationImage,
          borderRadius: borderRadius,
        ),
      );
    } else {
      child = Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: placeholderColor ?? AppColors.secondary,
          borderRadius: borderRadius,
        ),
        child: Center(
          child: Icon(
            Icons.image_outlined,
            size: 40.sp,
            color: const Color.fromARGB(255, 7, 7, 2).withValues(alpha: 0.5),
          ),
        ),
      );
    }

    if (padding != null) {
      return Padding(padding: padding!, child: child);
    }
    return child;
  }
}
