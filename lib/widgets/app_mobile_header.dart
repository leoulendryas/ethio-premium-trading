import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';

class AppMobileHeader extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showLogo;
  final bool showSearch;
  final bool showCart;
  final bool? showBackButton;
  final VoidCallback? onSearchTap;
  final VoidCallback? onBackTap;

  const AppMobileHeader({
    super.key,
    this.title,
    this.showLogo = true,
    this.showSearch = true,
    this.showCart = false,
    this.showBackButton,
    this.onSearchTap,
    this.onBackTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final canPop = Navigator.of(context).canPop();
    final shouldShowBack = showBackButton ?? canPop;

    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.lightSurface,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            width: 1,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            if (shouldShowBack)
              IconButton(
                icon: const Icon(Icons.arrow_back, size: 22),
                visualDensity: VisualDensity.compact,
                color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                onPressed: onBackTap ?? () => Navigator.of(context).maybePop(),
              ),
            Expanded(
              child: Text(
                title ?? (isAm ? 'ኢትዮ ፕሪሚየም' : 'ETHIO PREMIUM'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.headingFont(
                  context,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  letterSpacing: isAm ? 0 : 0.8,
                  color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                  isAmharic: isAm,
                ),
              ),
            ),

            // Cart Icon (if showCart is true)
            if (showCart)
              IconButton(
                icon: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 21,
                      color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                    ),
                    if (appState.cartCount > 0)
                      Positioned(
                        top: -4,
                        right: -4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1.5),
                          decoration: const BoxDecoration(
                            color: AppColors.redPrimary,
                          ),
                          constraints: const BoxConstraints(minWidth: 15, minHeight: 15),
                          child: Text(
                            '${appState.cartCount}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                tooltip: appState.tr('navCart'),
                visualDensity: VisualDensity.compact,
                onPressed: () {
                  if (appState.isMobileAppMode) {
                    appState.setMobileTab(3);
                  } else {
                    Navigator.of(context).pushNamed('/cart');
                  }
                },
              ),

            // Search Icon (switches to Products tab)
            if (showSearch)
              IconButton(
                icon: const Icon(Icons.search, size: 21),
                tooltip: appState.tr('search'),
                visualDensity: VisualDensity.compact,
                color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                onPressed: () {
                  if (onSearchTap != null) {
                    onSearchTap!();
                  } else {
                    appState.setMobileTab(1); // switch to Products tab
                  }
                },
              ),

            // Web preview switch badge (only when tested on web)
            if (kIsWeb)
              InkWell(
                onTap: () => appState.toggleMobileAppMode(),
                child: Container(
                  margin: const EdgeInsets.only(left: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  color: AppColors.redPrimary.withValues(alpha: 0.15),
                  child: Text(
                    'WEB',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      color: AppColors.redPrimary,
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
