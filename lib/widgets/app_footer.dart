import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../services/branch_service.dart';
import 'social_links_bar.dart';
import 'verify_et_standalone_dialog.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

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
    final isDesktop = screenWidth >= 1100;
    final isTablet = screenWidth >= 640 && screenWidth < 1100;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : const Color(0xFFEEEEEE),
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200 ? 60 : 24,
        vertical: 50,
      ),
      child: Column(
        children: [
          // Responsive Grid: 4 cols on desktop, 2x2 on tablet, 1 col on mobile
          if (isDesktop)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 3, child: _brandCol(context, isDark, isAm, appState)),
                const SizedBox(width: 40),
                Expanded(flex: 2, child: _quickLinksCol(context, isDark, isAm, appState)),
                const SizedBox(width: 40),
                Expanded(flex: 2, child: _categoriesCol(context, isDark, isAm, appState)),
                const SizedBox(width: 40),
                Expanded(flex: 3, child: _paymentAndAppCol(context, isDark, isAm, appState)),
              ],
            )
          else if (isTablet)
            Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _brandCol(context, isDark, isAm, appState)),
                    const SizedBox(width: 36),
                    Expanded(child: _paymentAndAppCol(context, isDark, isAm, appState)),
                  ],
                ),
                const SizedBox(height: 36),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _quickLinksCol(context, isDark, isAm, appState)),
                    const SizedBox(width: 36),
                    Expanded(child: _categoriesCol(context, isDark, isAm, appState)),
                  ],
                ),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _brandCol(context, isDark, isAm, appState),
                const SizedBox(height: 32),
                _quickLinksCol(context, isDark, isAm, appState),
                const SizedBox(height: 32),
                _categoriesCol(context, isDark, isAm, appState),
                const SizedBox(height: 32),
                _paymentAndAppCol(context, isDark, isAm, appState),
              ],
            ),

          const SizedBox(height: 40),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 24),

          // Bottom Bar using Wrap for overflow-proof responsiveness
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 12,
              children: [
                Text(
                  appState.tr('copyrightYear'),
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: () => Navigator.of(context).pushNamed('/privacy'),
                      child: Text(
                        appState.tr('privacyPolicy'),
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    InkWell(
                      onTap: () => Navigator.of(context).pushNamed('/legal'),
                      child: Text(
                        appState.tr('termsOfService'),
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _brandCol(BuildContext context, bool isDark, bool isAm, AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 36,
              height: 36,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppColors.redPrimary,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Image.asset(
                AppAssets.logo,
                width: 36,
                height: 36,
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
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                isAm ? 'ኢትዮ ፕሪሚየም ትሬዲንግ' : 'ETHIO PREMIUM TRADING',
                style: AppTheme.headingFont(
                  context,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                  isAmharic: isAm,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          appState.tr('aboutTeaserText'),
          style: TextStyle(
            fontSize: 13,
            height: 1.6,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 16),
        InkWell(
          onTap: () => _openMapUrl(BranchService.appleMapsUrl),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.location_on, size: 16, color: AppColors.redPrimary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  appState.tr('hqAddress'),
                  style: TextStyle(
                    fontSize: 12,
                    decoration: TextDecoration.underline,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.phone, size: 16, color: AppColors.redPrimary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '0952161601 / 0969163200 / 0952160103',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          isAm ? 'ማህበራዊ ገጾቻችን' : 'FOLLOW US ON SOCIAL',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
          ),
        ),
        const SizedBox(height: 10),
        SocialLinksBar(isDark: isDark, buttonSize: 34),
      ],
    );
  }

  Widget _quickLinksCol(BuildContext context, bool isDark, bool isAm, AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isAm ? 'ፈጣን ማውጫ' : 'QUICK LINKS',
          style: AppTheme.headingFont(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
            color: AppColors.redPrimary,
          ),
        ),
        const SizedBox(height: 16),
        _footerLink(context, '/', appState.tr('navHome'), isDark),
        _footerLink(context, '/products', appState.tr('navProducts'), isDark),
        _footerLink(context, '/gallery', appState.tr('navGallery'), isDark),
        _footerLink(context, '/quote', appState.tr('navQuote'), isDark),
        _footerLink(context, '/branches', appState.tr('navBranches'), isDark),
        _footerLink(context, '/about', appState.tr('navAbout'), isDark),
        _footerLink(context, '/faq', appState.tr('navFaq'), isDark),
        _footerLink(context, '/contact', appState.tr('navContact'), isDark),
        _footerLink(context, '/privacy', appState.tr('privacyPolicy'), isDark),
      ],
    );
  }

  Widget _categoriesCol(BuildContext context, bool isDark, bool isAm, AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isAm ? 'የምርት ምድቦች' : 'CATEGORIES',
          style: AppTheme.headingFont(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
            color: AppColors.redPrimary,
          ),
        ),
        const SizedBox(height: 16),
        _categoryLink(context, 'roofing', appState.tr('catRoofing'), isDark),
        _categoryLink(context, 'structural-steel', appState.tr('catStructuralSteel'), isDark),
        _categoryLink(context, 'rebar', appState.tr('catRebar'), isDark),
        _categoryLink(context, 'cement', appState.tr('catCement'), isDark),
      ],
    );
  }

  Widget _paymentAndAppCol(BuildContext context, bool isDark, bool isAm, AppState appState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isAm ? 'ደህንነቱ የተጠበቀ ክፍያና ማረጋገጫ' : 'VERIFY.ET & SECURE PAYMENTS',
          style: AppTheme.headingFont(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
            color: AppColors.redPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          isAm
              ? 'ቀጥታ ክፍያ ወደ Ethio Premium Trading PLC በቴሌብር (0952161601) ወይም በኢትዮጵያ ንግድ ባንክ (1000798561859)።'
              : 'Direct corporate settlement to Ethio Premium Trading PLC via Telebirr (0952161601) or Commercial Bank of Ethiopia (1000798561859).',
          style: TextStyle(
            fontSize: 12,
            height: 1.5,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _partnerBadge('Telebirr', AppColors.telebirrBlue),
            _partnerBadge('CBE', AppColors.cbeBirrPurple),
            _partnerBadge('BOA', const Color(0xFFD35400)),
            _partnerBadge('VERIFY.ET', AppColors.redPrimary),
          ],
        ),
        const SizedBox(height: 14),
        InkWell(
          onTap: () => VerifyEtStandaloneDialog.show(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.verified, size: 14, color: AppColors.redPrimary),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  isAm ? 'የባንክ ደረሰኝ በVerify.ET አረጋግጥ →' : 'Verify Bank Receipt (Verify.ET) →',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.redPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          isAm ? 'የሞባይል መተግበሪያ' : 'MOBILE APP (ANDROID / IOS)',
          style: AppTheme.headingFont(
            context,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
            color: AppColors.redPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightSurface,
            border: Border.all(color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shop, color: AppColors.redPrimary, size: 20),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DOWNLOAD ON',
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                  Text(
                    'Google Play Store',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _partnerBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _footerLink(BuildContext context, String route, String label, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () => Navigator.of(context).pushReplacementNamed(route),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
      ),
    );
  }

  Widget _categoryLink(BuildContext context, String catId, String label, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () {
          final state = context.read<AppState>();
          state.setSelectedCategory(catId);
          Navigator.of(context).pushReplacementNamed('/products');
        },
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
      ),
    );
  }
}
