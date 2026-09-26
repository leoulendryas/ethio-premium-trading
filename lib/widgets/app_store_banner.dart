import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../providers/app_state.dart';

class AppStoreBanner extends StatefulWidget {
  const AppStoreBanner({super.key});

  @override
  State<AppStoreBanner> createState() => _AppStoreBannerState();
}

class _AppStoreBannerState extends State<AppStoreBanner> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    if (!_isVisible) return const SizedBox.shrink();

    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;

    return Container(
      color: isDark ? const Color(0xFF161616) : const Color(0xFFEEEEEE),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            color: AppColors.redPrimary,
            child: const Icon(Icons.android, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                ),
                children: [
                  TextSpan(
                    text: isAm ? 'የኢትዮ ፕሪሚየም ሞባይል መተግበሪያ፡ ' : 'Ethio Premium Mobile App: ',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(
                    text: isAm
                        ? 'ለቀጥታ የሳይት ትዕዛዞች በGoogle Play Store ላይ በቅርቡ ይገኛል!'
                        : 'Deploy site orders effortlessly directly from your phone.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isAm
                        ? 'የመተግበሪያው ቅጂ እየተዘጋጀ ነው። በቅርቡ ይፋ ይሆናል!'
                        : 'Play Store bundle is ready for release build.',
                  ),
                  backgroundColor: AppColors.redPrimary,
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                ),
              );
            },
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              foregroundColor: AppColors.redPrimary,
            ),
            child: Text(
              isAm ? 'ይመልከቱ' : 'Learn More',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 16),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            onPressed: () => setState(() => _isVisible = false),
          ),
        ],
      ),
    );
  }
}
