import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/floating_whatsapp_button.dart';
import '../widgets/section_heading.dart';

class NotFoundScreen extends StatelessWidget {
  final String? routePath;

  const NotFoundScreen({
    super.key,
    this.routePath,
  });

  Future<void> _makePhoneCall(String phoneNumber) async {
    final uri = Uri.parse('tel:$phoneNumber');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final isTablet = screenWidth >= 640 && screenWidth < 1024;

    final displayPath = (routePath != null && routePath!.isNotEmpty && routePath != '/')
        ? routePath!
        : null;

    final isApp = appState.isMobileAppMode;

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: '404 - Not Found',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
            )
          : const AppHeader(activeRoute: '/404'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/404'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 404 Hero Section
            Container(
              width: double.infinity,
              color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 24,
                vertical: screenWidth > 600 ? 64 : 44,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: Column(
                    children: [
                      // Status Badge
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        color: AppColors.redPrimary,
                        child: Text(
                          appState.tr('notFoundBadge'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Large 404 Headline
                      Text(
                        '404',
                        style: TextStyle(
                          fontSize: screenWidth < 600 ? 76 : 110,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -2,
                          height: 1.0,
                          color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Architectural Accent Line
                      Container(
                        width: 80,
                        height: 4,
                        color: AppColors.redPrimary,
                      ),
                      const SizedBox(height: 20),

                      // Heading Title
                      Text(
                        appState.tr('notFoundTitle'),
                        textAlign: TextAlign.center,
                        style: AppTheme.headingFont(
                          context,
                          fontSize: screenWidth < 600 ? 22 : 30,
                          fontWeight: FontWeight.w900,
                          isAmharic: isAm,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Subtitle / Explanatory description
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 680),
                        child: Text(
                          appState.tr('notFoundDesc'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: screenWidth < 600 ? 14.5 : 16,
                            height: 1.6,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                      ),

                      if (displayPath != null) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.darkCard : AppColors.lightCard,
                            border: Border.all(
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            appState.tr('notFoundPath', params: {'path': displayPath}),
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 13,
                              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 32),

                      // Primary Navigation Buttons
                      Wrap(
                        spacing: 14,
                        runSpacing: 12,
                        alignment: WrapAlignment.center,
                        children: [
                          // Go Back Button
                          ElevatedButton.icon(
                            onPressed: () {
                              if (Navigator.of(context).canPop()) {
                                Navigator.of(context).pop();
                              } else {
                                Navigator.of(context).pushReplacementNamed('/');
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.redPrimary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                            ),
                            icon: const Icon(Icons.arrow_back, size: 18),
                            label: Text(
                              appState.tr('goBack'),
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),

                          // Back to Home Button
                          OutlinedButton.icon(
                            onPressed: () {
                              if (isApp) {
                                appState.setMobileTab(0);
                                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
                              } else {
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  '/',
                                  (route) => false,
                                );
                              }
                            },
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                              side: BorderSide(
                                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                                width: 1.5,
                              ),
                            ),
                            icon: const Icon(Icons.home_outlined, size: 18),
                            label: Text(
                              appState.tr('backToHome'),
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),

                          // Browse Catalog Button
                          OutlinedButton.icon(
                            onPressed: () {
                              if (isApp) {
                                appState.setMobileTab(1);
                                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
                              } else {
                                Navigator.of(context).pushNamed('/products');
                              }
                            },
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                              side: BorderSide(
                                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                                width: 1.5,
                              ),
                            ),
                            icon: const Icon(Icons.grid_view_outlined, size: 18),
                            label: Text(
                              appState.tr('exploreCatalog'),
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Quick Product Navigation Cards
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: screenWidth > 600 ? 54 : 36,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1040),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeading(
                        title: appState.tr('quickLinksTitle'),
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      Text(
                        appState.tr('quickLinksSubtitle'),
                        style: TextStyle(
                          fontSize: 14.5,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                      ),
                      const SizedBox(height: 24),

                      LayoutBuilder(
                        builder: (context, constraints) {
                          final double itemWidth;
                          if (isDesktop) {
                            itemWidth = (constraints.maxWidth - 36) / 3;
                          } else if (isTablet) {
                            itemWidth = (constraints.maxWidth - 18) / 2;
                          } else {
                            itemWidth = constraints.maxWidth;
                          }

                          return Wrap(
                            spacing: 18,
                            runSpacing: 18,
                            children: [
                              _quickDestinationCard(
                                context,
                                width: itemWidth,
                                title: appState.tr('quickCatRoofing'),
                                subtitle: isAm
                                    ? 'የተረጋገጠ የኢጂኤ፣ ቆርቆሮና የሰሌዳ ጣሪያዎች'
                                    : 'Certified EGA, CIS Galvanized & Prepainted',
                                icon: Icons.roofing_outlined,
                                route: '/products',
                                isDark: isDark,
                              ),
                              _quickDestinationCard(
                                context,
                                width: itemWidth,
                                title: appState.tr('quickCatRebar'),
                                subtitle: isAm
                                    ? 'Grade 60 / B500B የፌሮ ብረት ዝርዝር'
                                    : 'Grade 60 High-Yield Reinforcement Steel',
                                icon: Icons.view_column_outlined,
                                route: '/products',
                                isDark: isDark,
                              ),
                              _quickDestinationCard(
                                context,
                                width: itemWidth,
                                title: appState.tr('quickCatCement'),
                                subtitle: isAm
                                    ? 'ዳንጎቴ፣ ደርባ፣ ሙገርና ናሽናል ሲሚንቶ'
                                    : 'Dangote, Derba, Mugher & National OPC/PPC',
                                icon: Icons.inventory_2_outlined,
                                route: '/products',
                                isDark: isDark,
                              ),
                              _quickDestinationCard(
                                context,
                                width: itemWidth,
                                title: appState.tr('navQuote'),
                                subtitle: isAm
                                    ? 'የፕሮጀክት BOQ ዝርዝር በመላክ የጅምላ ዋጋ ያግኙ'
                                    : 'Submit your BOQ for custom commercial pricing',
                                icon: Icons.request_quote_outlined,
                                route: '/quote',
                                isDark: isDark,
                              ),
                              _quickDestinationCard(
                                context,
                                width: itemWidth,
                                title: appState.tr('navBranches'),
                                subtitle: isAm
                                    ? 'የቃሊቲና መርካቶ መጋዘኖቻችንን ይጎብኙ'
                                    : 'Locate our Addis Ababa depots & warehouses',
                                icon: Icons.location_on_outlined,
                                route: '/branches',
                                isDark: isDark,
                              ),
                              _quickDestinationCard(
                                context,
                                width: itemWidth,
                                title: appState.tr('navContact'),
                                subtitle: isAm
                                    ? 'ከቴክኒክና የሽያጭ ቡድናችን ጋር ይነጋገሩ'
                                    : 'Direct hotline & commercial consultation',
                                icon: Icons.support_agent_outlined,
                                route: '/contact',
                                isDark: isDark,
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Immediate Support Callout Banner
            Container(
              width: double.infinity,
              color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1040),
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : AppColors.lightCard,
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                appState.tr('needImmediateHelp'),
                                style: AppTheme.headingFont(
                                  context,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                appState.tr('needImmediateHelpDesc'),
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 20),
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          children: [
                            ElevatedButton.icon(
                              onPressed: () => FloatingWhatsAppButton.openWhatsApp(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF25D366),
                                foregroundColor: Colors.white,
                              ),
                              icon: const Icon(Icons.chat, size: 16),
                              label: Text(appState.tr('chatOnWhatsApp')),
                            ),
                            OutlinedButton.icon(
                              onPressed: () => _makePhoneCall('+251952161601'),
                              icon: const Icon(Icons.call, size: 16),
                              label: Text(appState.tr('callSalesDesk')),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            if (!isApp)
              const AppFooter()
            else
              const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _quickDestinationCard(
    BuildContext context, {
    required double width,
    required String title,
    required String subtitle,
    required IconData icon,
    required String route,
    required bool isDark,
  }) {
    return InkWell(
      onTap: () => Navigator.of(context).pushNamed(route),
      child: Container(
        width: width,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              color: AppColors.redPrimary,
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : AppColors.lightTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right,
              size: 20,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
