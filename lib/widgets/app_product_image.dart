import 'dart:convert';
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

/// Reusable image widget that automatically handles local asset paths,
/// remote network URLs, and base64 data URIs with loading and fallback handling.
class AppProductImage extends StatelessWidget {
  final String imagePath;
  final BoxFit fit;
  final double? width;
  final double? height;
  final Widget Function(BuildContext, Object, StackTrace?)? errorBuilder;
  final Widget? placeholder;

  const AppProductImage({
    super.key,
    required this.imagePath,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.errorBuilder,
    this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    if (imagePath.startsWith('data:image/')) {
      try {
        final commaIndex = imagePath.indexOf(',');
        if (commaIndex != -1) {
          final base64Str = imagePath.substring(commaIndex + 1);
          final bytes = base64Decode(base64Str);
          return Image.memory(
            bytes,
            width: width,
            height: height,
            fit: fit,
            errorBuilder: errorBuilder ??
                (ctx, err, stack) => Center(
                      child: Icon(
                        Icons.image_not_supported,
                        size: width != null && width! < 100 ? 28 : 48,
                        color: AppColors.darkBorderLight,
                      ),
                    ),
          );
        }
      } catch (_) {}
    }

    final isNetwork = imagePath.startsWith('http://') || imagePath.startsWith('https://');

    if (isNetwork) {
      return Image.network(
        imagePath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: errorBuilder ??
            (ctx, err, stack) => Center(
                  child: Icon(
                    Icons.construction,
                    size: width != null && width! < 100 ? 28 : 48,
                    color: AppColors.darkBorderLight,
                  ),
                ),
        loadingBuilder: (ctx, child, progress) {
          if (progress == null) return child;
          return placeholder ??
              const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.redPrimary,
                ),
              );
        },
      );
    }

    return Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: errorBuilder ??
          (ctx, err, stack) => Center(
                child: Icon(
                  Icons.construction,
                  size: width != null && width! < 100 ? 28 : 48,
                  color: AppColors.darkBorderLight,
                ),
              ),
    );
  }
}
