import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:layan_plus/core/theme/app_colors.dart';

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

class SafeNetworkImage extends StatelessWidget {
  final dynamic url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? placeholderColor;
  final IconData? placeholderIcon;
  final Widget? customPlaceholder;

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
  });

  @override
  Widget build(BuildContext context) {
    if (!isValidImageUrl(url)) {
      return _buildPlaceholder();
    }

    final imageUrl = url.toString();

    Widget imageWidget = Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _buildPlaceholder();
      },
      errorBuilder: (context, error, stackTrace) {
        debugPrint('Image loading error for $imageUrl: $error');
        return _buildPlaceholder();
      },
    );

    if (borderRadius != null) {
      imageWidget = ClipRRect(borderRadius: borderRadius!, child: imageWidget);
    }

    if (width != null || height != null) {
      return SizedBox(width: width, height: height, child: imageWidget);
    }

    return imageWidget;
  }

  Widget _buildPlaceholder() {
    if (customPlaceholder != null) {
      return customPlaceholder!;
    }
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: placeholderColor ?? AppColors.secondary,
        borderRadius: borderRadius,
      ),
      child: Center(
        child: Icon(
          placeholderIcon ?? Icons.image_outlined,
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
            color: AppColors.accent.withValues(alpha: 0.5),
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
