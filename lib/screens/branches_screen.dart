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

class BranchesScreen extends StatelessWidget {
  const BranchesScreen({super.key});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri.parse('tel:$cleanPhone');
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

    return Scaffold(
      appBar: const AppHeader(activeRoute: '/branches'),
      endDrawer: const AppDrawer(activeRoute: '/branches'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Page Header
            Container(
              width: double.infinity,
              color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 24,
                vertical: 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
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

            // Branches Grid
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 50,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final colCount = isDesktop ? 2 : 1;
                      final cardWidth = (constraints.maxWidth - (colCount - 1) * 24) / colCount;

                      return Wrap(
                        spacing: 24,
                        runSpacing: 24,
                        children: BranchService.branches.map((b) {
                          return _branchCard(context, b, cardWidth, isDark, isAm, appState);
                        }).toList(),
                      );
                    },
                  ),
                ),
              ),
            ),

            const AppFooter(),
          ],
        ),
      ),
    );
  }

  Widget _branchCard(
    BuildContext context,
    Branch b,
    double width,
    bool isDark,
    bool isAm,
    AppState appState,
  ) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                color: AppColors.redPrimary,
                child: Text(
                  b.getCity(appState.currentLanguage).toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const Icon(Icons.business, color: AppColors.redPrimary, size: 20),
            ],
          ),
          const SizedBox(height: 16),

          Text(
            b.getName(appState.currentLanguage),
            style: AppTheme.headingFont(
              context,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              isAmharic: isAm,
            ),
          ),
          const SizedBox(height: 14),

          // Address
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.location_on_outlined, size: 18, color: AppColors.redPrimary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  b.getAddress(appState.currentLanguage),
                  style: const TextStyle(fontSize: 13, height: 1.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Phone
          Row(
            children: [
              const Icon(Icons.phone_outlined, size: 18, color: AppColors.redPrimary),
              const SizedBox(width: 10),
              InkWell(
                onTap: () => _makePhoneCall(b.phone),
                child: Text(
                  b.phone,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Hours
          Row(
            children: [
              const Icon(Icons.schedule, size: 18, color: AppColors.redPrimary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  b.getHours(appState.currentLanguage),
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 16),

          // Services available at this branch
          Text(
            isAm ? 'በዚህ ቅርንጫፍ የሚሰጡ አገልግሎቶች:' : 'Available Stock & Dispatch Services:',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...b.getServices(appState.currentLanguage).map((srv) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  const Icon(Icons.check, size: 14, color: AppColors.redPrimary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      srv,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _makePhoneCall(b.phone),
                  icon: const Icon(Icons.phone, size: 16),
                  label: Text(isAm ? 'ደውል' : 'Call Depot'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pushNamed('/quote'),
                  icon: const Icon(Icons.request_quote_outlined, size: 16),
                  label: Text(isAm ? 'ዋጋ ጠይቅ' : 'Request Quote'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
