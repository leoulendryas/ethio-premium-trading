import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import 'verify_et_standalone_dialog.dart';

class AppDrawer extends StatelessWidget {
  final String activeRoute;

  const AppDrawer({super.key, required this.activeRoute});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;

    return Drawer(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Drawer Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                border: Border(
                  bottom: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          color: AppColors.redPrimary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Image.asset(
                          AppAssets.logo,
                          width: 38,
                          height: 38,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Center(
                            child: Text(
                              'EPT',
                              style: AppTheme.headingFont(
                                context,
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                color: AppColors.pureWhite,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          isAm ? 'ኢትዮ ፕሪሚየም' : 'ETHIO PREMIUM',
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            isAmharic: isAm,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    appState.tr('appTagline'),
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // Navigation Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 12),
                children: [
                  _drawerItem(context, '/', Icons.home_outlined, appState.tr('navHome')),
                  _drawerItem(context, '/products', Icons.grid_view_outlined, appState.tr('navProducts')),
                  _drawerItem(context, '/quote', Icons.request_quote_outlined, appState.tr('navQuote')),
                  _drawerItem(context, '/branches', Icons.location_on_outlined, appState.tr('navBranches')),
                  _drawerItem(context, '/about', Icons.info_outline, appState.tr('navAbout')),
                  _drawerItem(context, '/faq', Icons.help_outline, appState.tr('navFaq')),
                  _drawerItem(context, '/contact', Icons.phone_outlined, appState.tr('navContact')),
                  _drawerItem(context, '/cart', Icons.shopping_bag_outlined, '${appState.tr('navCart')} (${appState.cartCount})'),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.verified, color: AppColors.redPrimary),
                    title: Text(
                      isAm ? 'የባንክ ደረሰኝ በVerify.ET አረጋግጥ' : 'Verify Bank Receipt (Verify.ET)',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      VerifyEtStandaloneDialog.show(context);
                    },
                  ),
                ],
              ),
            ),

            // Footer controls in drawer
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                border: Border(
                  top: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Language Toggle
                  OutlinedButton.icon(
                    onPressed: () => appState.toggleLanguage(),
                    icon: const Icon(Icons.language, size: 16, color: AppColors.redPrimary),
                    label: Text(
                      isAm ? 'English' : 'አማርኛ',
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                  // Theme Toggle
                  IconButton(
                    icon: Icon(
                      isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                      color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                    ),
                    onPressed: () => appState.toggleTheme(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context,
    String route,
    IconData icon,
    String title,
  ) {
    final appState = context.read<AppState>();
    final isDark = appState.isDarkMode;
    final isSelected = activeRoute == route;

    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? AppColors.redPrimary : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
        size: 22,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          color: isSelected
              ? AppColors.redPrimary
              : (isDark ? AppColors.pureWhite : AppColors.lightTextPrimary),
        ),
      ),
      trailing: isSelected
          ? Container(width: 4, height: 20, color: AppColors.redPrimary)
          : null,
      onTap: () {
        Navigator.of(context).pop();
        if (!isSelected) {
          Navigator.of(context).pushReplacementNamed(route);
        }
      },
    );
  }
}
