import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/branch.dart';
import '../providers/app_state.dart';
import '../services/branch_service.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';

class BranchesScreen extends StatelessWidget {
  const BranchesScreen({super.key});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri.parse('tel:$cleanPhone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openMapUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final branch = BranchService.mainBranch;
    final isApp = appState.isMobileAppMode;

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: isAm ? 'ቅርንጫፎች እና መጋዘኖች' : 'Branches & Distribution',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
            )
          : const AppHeader(activeRoute: '/branches'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/branches'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Page Header (Website only)
            if (!isApp)
              Container(
                width: double.infinity,
                color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : 24,
                  vertical: 40,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appState.tr('branchesTitle'),
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          appState.tr('branchesSubtitle'),
                          style: TextStyle(
                            fontSize: 15,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Main Location Presentation
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 14 : 20),
                vertical: isApp ? 16 : 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: _mainBranchCard(context, branch, isDesktop, isDark, isAm, appState),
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

  Widget _mainBranchCard(
    BuildContext context,
    Branch b,
    bool isDesktop,
    bool isDark,
    bool isAm,
    AppState appState,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : const Color(0xFFF3F3F3),
              border: Border(
                bottom: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      color: AppColors.redPrimary,
                      child: Text(
                        isAm ? 'ብቸኛና ዋና ዴፖ' : 'OFFICIAL SOLE BRANCH & DEPOT',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      b.getCity(appState.currentLanguage).toUpperCase(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                        color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : Colors.white,
                    border: Border.all(
                      color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.gps_fixed, size: 13, color: AppColors.redPrimary),
                      const SizedBox(width: 6),
                      Text(
                        appState.tr('gpsCoordinates'),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Interactive Map Card Banner
          InkWell(
            onTap: () => _openMapUrl(b.appleMapsUrl),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF141414) : const Color(0xFFEFEFEF),
                border: Border(
                  bottom: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.redPrimary.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.redPrimary, width: 2),
                    ),
                    child: const Center(
                      child: Icon(Icons.location_on, size: 36, color: AppColors.redPrimary),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    b.getName(appState.currentLanguage),
                    textAlign: TextAlign.center,
                    style: AppTheme.headingFont(
                      context,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      isAmharic: isAm,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    b.getAddress(appState.currentLanguage),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 12,
                    runSpacing: 10,
                    alignment: WrapAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => _openMapUrl(b.appleMapsUrl),
                        icon: const Icon(Icons.map, size: 16),
                        label: Text(appState.tr('openInAppleMaps')),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _openMapUrl(b.googleMapsUrl),
                        icon: const Icon(Icons.open_in_new, size: 16),
                        label: Text(appState.tr('openInGoogleMaps')),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Content Details Section
          Padding(
            padding: const EdgeInsets.all(28),
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 5,
                        child: _branchContactDetails(context, b, isDark, isAm, appState),
                      ),
                      const SizedBox(width: 40),
                      Container(
                        width: 1,
                        height: 280,
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        flex: 6,
                        child: _branchServices(context, b, isDark, isAm, appState),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _branchContactDetails(context, b, isDark, isAm, appState),
                      const SizedBox(height: 24),
                      Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      const SizedBox(height: 20),
                      _branchServices(context, b, isDark, isAm, appState),
                    ],
                  ),
          ),

          // Footer Action Buttons
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : const Color(0xFFF9F9F9),
              border: Border(
                top: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ),
            ),
            child: Wrap(
              spacing: 14,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: () => _makePhoneCall(b.phone),
                  icon: const Icon(Icons.phone, size: 16),
                  label: Text(isAm ? 'ወደ ዴፖው ደውል (0952161601)' : 'Call Depot (0952161601)'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pushNamed('/quote'),
                  icon: const Icon(Icons.request_quote_outlined, size: 16),
                  label: Text(isAm ? 'ዋጋ መጠየቂያ ላክ' : 'Request Commercial Quote'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pushNamed('/products'),
                  icon: const Icon(Icons.inventory_2_outlined, size: 16),
                  label: Text(isAm ? 'ምርቶችን ተመልከት' : 'Browse Product Catalog'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _branchContactDetails(
    BuildContext context,
    Branch b,
    bool isDark,
    bool isAm,
    AppState appState,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isAm ? 'የመገኛና የግንኙነት ዝርዝር' : 'Location & Contact Information',
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 16),

        // Address
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.location_on_outlined, size: 20, color: AppColors.redPrimary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isAm ? 'አድራሻ' : 'Physical Address',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  InkWell(
                    onTap: () => _openMapUrl(b.appleMapsUrl),
                    child: Text(
                      b.getAddress(appState.currentLanguage),
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Direct Phones
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.phone_outlined, size: 20, color: AppColors.redPrimary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isAm ? 'የቀጥታ ስልክ መስመሮች' : 'Direct Dispatch Hotlines',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    children: [
                      _clickablePhone('0952161601'),
                      _clickablePhone('0969163200'),
                      _clickablePhone('0952160103'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Hours
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.schedule, size: 20, color: AppColors.redPrimary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isAm ? 'የስራ ሰዓት' : 'Operating Schedule',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    b.getHours(appState.currentLanguage),
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Email
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.email_outlined, size: 20, color: AppColors.redPrimary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isAm ? 'ኢሜይል' : 'Sales Email',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    b.email,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _clickablePhone(String phone) {
    return InkWell(
      onTap: () => _makePhoneCall(phone),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            phone,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.underline,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.call, size: 12, color: AppColors.redPrimary),
        ],
      ),
    );
  }

  Widget _branchServices(
    BuildContext context,
    Branch b,
    bool isDark,
    bool isAm,
    AppState appState,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isAm ? 'በዴፖው የሚሰጡ አገልግሎቶችና ክምችት:' : 'Available Stock & Dispatch Capabilities:',
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 14),
        ...b.getServices(appState.currentLanguage).map((srv) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle, size: 16, color: AppColors.redPrimary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    srv,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
