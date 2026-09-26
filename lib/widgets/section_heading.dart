import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';

class SectionHeading extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onActionTap;
  final bool isAmharic;
  final bool isDark;

  const SectionHeading({
    super.key,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onActionTap,
    this.isAmharic = false,
    this.isDark = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Red accent architectural vertical line
          Container(
            width: 4,
            height: subtitle != null ? 48 : 32,
            color: AppColors.redPrimary,
          ),
          const SizedBox(width: 14),

          // Title & optional Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.headingFont(
                    context,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                    isAmharic: isAmharic,
                    letterSpacing: isAmharic ? 0 : -0.5,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: 14,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),

          // Action button (e.g. "View All ->")
          if (actionLabel != null && onActionTap != null)
            InkWell(
              onTap: onActionTap,
              child: Row(
                children: [
                  Text(
                    actionLabel!,
                    style: const TextStyle(
                      color: AppColors.redPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.arrow_forward, size: 16, color: AppColors.redPrimary),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
