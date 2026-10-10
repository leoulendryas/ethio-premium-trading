import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../providers/app_state.dart';
import '../screens/cart_screen.dart';
import '../screens/catalog_screen.dart';
import '../screens/home_screen.dart';
import '../screens/more_screen.dart';
import '../screens/quote_screen.dart';

class MobileAppShell extends StatelessWidget {
  const MobileAppShell({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final currentTab = appState.selectedMobileTab;

    final tabs = const [
      HomeScreen(),
      CatalogScreen(),
      QuoteScreen(),
      CartScreen(),
      MoreScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: currentTab.clamp(0, tabs.length - 1),
        children: tabs,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF121212) : Colors.white,
          border: Border(
            top: BorderSide(
              color: isDark ? const Color(0xFF282828) : const Color(0xFFE5E5E5),
              width: 1.0,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.08),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _navItem(
                  context,
                  index: 0,
                  currentIndex: currentTab,
                  label: appState.tr('navHome'),
                  outlinedIcon: Icons.home_outlined,
                  filledIcon: Icons.home,
                  isDark: isDark,
                  onTap: () => appState.setMobileTab(0),
                ),
                _navItem(
                  context,
                  index: 1,
                  currentIndex: currentTab,
                  label: appState.tr('navProducts'),
                  outlinedIcon: Icons.grid_view_outlined,
                  filledIcon: Icons.grid_view_rounded,
                  isDark: isDark,
                  onTap: () => appState.setMobileTab(1),
                ),
                _navItem(
                  context,
                  index: 2,
                  currentIndex: currentTab,
                  label: appState.tr('navQuote'),
                  outlinedIcon: Icons.request_quote_outlined,
                  filledIcon: Icons.request_quote_rounded,
                  isDark: isDark,
                  onTap: () => appState.setMobileTab(2),
                ),
                _navItem(
                  context,
                  index: 3,
                  currentIndex: currentTab,
                  label: appState.tr('navCart'),
                  outlinedIcon: Icons.shopping_bag_outlined,
                  filledIcon: Icons.shopping_bag_rounded,
                  isDark: isDark,
                  badgeCount: appState.cartCount,
                  onTap: () => appState.setMobileTab(3),
                ),
                _navItem(
                  context,
                  index: 4,
                  currentIndex: currentTab,
                  label: isAm ? 'ተጨማሪ' : 'More',
                  outlinedIcon: Icons.widgets_outlined,
                  filledIcon: Icons.widgets_rounded,
                  isDark: isDark,
                  onTap: () => appState.setMobileTab(4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    BuildContext context, {
    required int index,
    required int currentIndex,
    required String label,
    required IconData outlinedIcon,
    required IconData filledIcon,
    required bool isDark,
    required VoidCallback onTap,
    int badgeCount = 0,
  }) {
    final isSelected = index == currentIndex;
    final activeColor = AppColors.redPrimary;
    final inactiveColor = isDark ? const Color(0xFF8E8E93) : const Color(0xFF757575);

    return Expanded(
      child: InkWell(
        onTap: onTap,
        splashColor: AppColors.redPrimary.withValues(alpha: 0.1),
        highlightColor: Colors.transparent,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  isSelected ? filledIcon : outlinedIcon,
                  size: 22,
                  color: isSelected ? activeColor : inactiveColor,
                ),
                if (badgeCount > 0)
                  Positioned(
                    top: -5,
                    right: -9,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1.5),
                      decoration: BoxDecoration(
                        color: AppColors.redPrimary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      constraints: const BoxConstraints(minWidth: 16, minHeight: 14),
                      child: Text(
                        badgeCount > 99 ? '99+' : '$badgeCount',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          height: 1.1,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                color: isSelected ? activeColor : inactiveColor,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
