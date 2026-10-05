import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import 'verify_et_standalone_dialog.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final String activeRoute;
  final VoidCallback? onSearchPressed;

  const AppHeader({
    super.key,
    required this.activeRoute,
    this.onSearchPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(72);

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;

    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.lightSurface,
        border: Border(
          bottom: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            width: 1,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200 ? 40 : 20,
      ),
      child: Row(
        children: [
          // Logo & Brand Name
          InkWell(
            onTap: () => Navigator.of(context).pushNamed('/'),
            hoverColor: Colors.transparent,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Sharp Architectural Red Logo Mark
                Container(
                  width: 40,
                  height: 40,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.redPrimary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Image.asset(
                    AppAssets.logo,
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Text(
                        'EPT',
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          color: AppColors.pureWhite,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                if (screenWidth >= 380) ...[
                  const SizedBox(width: 10),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isAm ? 'ኢትዮ ፕሪሚየም' : 'ETHIO PREMIUM',
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                          letterSpacing: isAm ? 0 : 0.8,
                          isAmharic: isAm,
                        ),
                      ),
                      if (screenWidth >= 640)
                        Text(
                          isAm ? 'ትሬዲንግ · የኮንስትራክሽን ዕቃዎች' : 'TRADING · CONSTRUCTION MATERIALS',
                          style: AppTheme.bodyFont(
                            context,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.redPrimary,
                            letterSpacing: 1.2,
                            isAmharic: isAm,
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          const Spacer(),

          // Desktop Navigation Links
          if (isDesktop) ...[
            _navItem(context, '/', appState.tr('navHome'), activeRoute == '/'),
            _navItem(context, '/products', appState.tr('navProducts'), activeRoute == '/products'),
            _navItem(context, '/quote', appState.tr('navQuote'), activeRoute == '/quote'),
            _navItem(context, '/branches', appState.tr('navBranches'), activeRoute == '/branches'),
            _navItem(context, '/about', appState.tr('navAbout'), activeRoute == '/about'),
            _navItem(context, '/faq', appState.tr('navFaq'), activeRoute == '/faq'),
            _navItem(context, '/contact', appState.tr('navContact'), activeRoute == '/contact'),
            const SizedBox(width: 16),
          ],

          // Language Toggle (EN / AM)
          InkWell(
            onTap: () => appState.toggleLanguage(),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                border: Border.all(
                  color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                ),
                borderRadius: BorderRadius.zero,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.language, size: 16, color: AppColors.redPrimary),
                  const SizedBox(width: 6),
                  Text(
                    isAm ? 'EN' : 'አማ',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),

          // Theme Toggle (Dark / Light)
          IconButton(
            tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
            onPressed: () => appState.toggleTheme(),
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              size: 20,
              color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
            ),
          ),

          // Verify.ET Receipt Verification Tool
          IconButton(
            tooltip: isAm ? 'የባንክ ደረሰኝ በVerify.ET አረጋግጥ' : 'Verify Bank Receipt (Verify.ET)',
            onPressed: () => VerifyEtStandaloneDialog.show(context),
            icon: const Icon(
              Icons.verified_outlined,
              size: 21,
              color: AppColors.redPrimary,
            ),
          ),

          // Search button
          IconButton(
            tooltip: appState.tr('search'),
            onPressed: () {
              if (activeRoute != '/products') {
                Navigator.of(context).pushNamed('/products');
              } else if (onSearchPressed != null) {
                onSearchPressed!();
              }
            },
            icon: Icon(
              Icons.search,
              size: 22,
              color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
            ),
          ),

          // Cart Icon with live badge
          InkWell(
            onTap: () => Navigator.of(context).pushNamed('/cart'),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 24,
                    color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                  ),
                  if (appState.cartCount > 0)
                    Positioned(
                      top: -6,
                      right: -8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.redPrimary,
                          borderRadius: BorderRadius.zero,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          '${appState.cartCount}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.pureWhite,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Mobile Drawer Hamburger Button
          if (!isDesktop) ...[
            const SizedBox(width: 6),
            IconButton(
              icon: Icon(
                Icons.menu,
                size: 26,
                color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
              ),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _navItem(
    BuildContext context,
    String route,
    String label,
    bool isActive,
  ) {
    final appState = context.read<AppState>();
    final isDark = appState.isDarkMode;

    return InkWell(
      onTap: () {
        if (!isActive) {
          Navigator.of(context).pushReplacementNamed(route);
        }
      },
      hoverColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? AppColors.redPrimary : Colors.transparent,
              width: 2.5,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
            color: isActive
                ? AppColors.redPrimary
                : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
          ),
        ),
      ),
    );
  }
}
