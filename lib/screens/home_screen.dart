import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../services/product_repository.dart';
import '../services/review_service.dart';
import '../widgets/animated_material_cube.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/app_store_banner.dart';
import '../widgets/app_product_image.dart';
import '../widgets/product_card.dart';
import '../widgets/section_heading.dart';
import '../widgets/material_calculator_dialog.dart';
import '../widgets/verify_et_standalone_dialog.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final isApp = appState.isMobileAppMode;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final isTablet = screenWidth >= 640 && screenWidth < 1024;

    final popularProducts = ProductRepository.getPopularProducts();
    final testimonials = ReviewService.getFeaturedTestimonials();

    return Scaffold(
      appBar: isApp
          ? const AppMobileHeader()
          : const AppHeader(activeRoute: '/'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (!isApp) ...[
              // Website layout
              const AppStoreBanner(),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBackground : const Color(0xFFF0F0F0),
                  border: Border(
                    bottom: BorderSide(
                      color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                    ),
                  ),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : (screenWidth > 600 ? 32 : 20),
                  vertical: isDesktop ? 80 : 40,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1300),
                    child: isDesktop
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 6,
                                child: _heroContent(context, isDark, isAm, appState),
                              ),
                              const SizedBox(width: 40),
                              Expanded(
                                flex: 5,
                                child: Center(
                                  child: AnimatedMaterialCube(isAmharic: isAm),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              _heroContent(context, isDark, isAm, appState),
                              const SizedBox(height: 40),
                              AnimatedMaterialCube(isAmharic: isAm),
                            ],
                          ),
                  ),
                ),
              ),

              // 2. VALUE PROPOSITIONS STRIP
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : (screenWidth > 600 ? 32 : 20),
                  vertical: 50,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1300),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeading(
                          title: appState.tr('valuePropsTitle'),
                          isAmharic: isAm,
                          isDark: isDark,
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final colCount = isDesktop ? 4 : (isTablet ? 2 : 1);
                            final width = (constraints.maxWidth - (colCount - 1) * 20) / colCount;

                            return Wrap(
                              spacing: 20,
                              runSpacing: 20,
                              children: [
                                _valueCard(
                                  context,
                                  width: width,
                                  icon: Icons.verified_outlined,
                                  title: appState.tr('vp1Title'),
                                  desc: appState.tr('vp1Desc'),
                                  isDark: isDark,
                                ),
                                _valueCard(
                                  context,
                                  width: width,
                                  icon: Icons.local_shipping_outlined,
                                  title: appState.tr('vp2Title'),
                                  desc: appState.tr('vp2Desc'),
                                  isDark: isDark,
                                ),
                                _valueCard(
                                  context,
                                  width: width,
                                  icon: Icons.handshake_outlined,
                                  title: appState.tr('vp3Title'),
                                  desc: appState.tr('vp3Desc'),
                                  isDark: isDark,
                                ),
                                _valueCard(
                                  context,
                                  width: width,
                                  icon: Icons.price_check_outlined,
                                  title: appState.tr('vp4Title'),
                                  desc: appState.tr('vp4Desc'),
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

              // 3. CATEGORY GRID
              Container(
                width: double.infinity,
                color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : (screenWidth > 600 ? 32 : 20),
                  vertical: 60,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1300),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeading(
                          title: appState.tr('shopByCategory'),
                          subtitle: appState.tr('categorySubtitle'),
                          actionLabel: isAm ? 'ሁሉንም እይ' : 'View Full Catalog',
                          onActionTap: () => Navigator.of(context).pushNamed('/products'),
                          isAmharic: isAm,
                          isDark: isDark,
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final colCount = isDesktop ? 4 : (isTablet ? 2 : 1);
                            final width = (constraints.maxWidth - (colCount - 1) * 20) / colCount;

                            return Wrap(
                              spacing: 20,
                              runSpacing: 20,
                              children: ProductRepository.categories.map((cat) {
                                return _categoryCard(context, cat, width, isDark, isAm, appState);
                              }).toList(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 4. POPULAR THIS MONTH
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : (screenWidth > 600 ? 32 : 20),
                  vertical: 60,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1300),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeading(
                          title: appState.tr('popularThisMonth'),
                          subtitle: appState.tr('popularSubtitle'),
                          actionLabel: isAm ? 'ተጨማሪ ምርቶች' : 'View All Products',
                          onActionTap: () => Navigator.of(context).pushNamed('/products'),
                          isAmharic: isAm,
                          isDark: isDark,
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isMobile = !isDesktop && !isTablet;
                            final colCount = isDesktop ? 3 : 2;
                            final spacing = isDesktop ? 24.0 : (isTablet ? 16.0 : 10.0);
                            final width = (constraints.maxWidth - (colCount - 1) * spacing) / colCount;

                            return Wrap(
                              spacing: spacing,
                              runSpacing: spacing,
                              children: popularProducts.take(6).map((prod) {
                                return SizedBox(
                                  width: width,
                                  child: ProductCard(
                                    product: prod,
                                    isCompact: isMobile,
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 5. TESTIMONIALS
              Container(
                width: double.infinity,
                color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : (screenWidth > 600 ? 32 : 20),
                  vertical: 60,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1300),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeading(
                          title: isAm ? 'የኮንትራክተሮችና ግንበኞች ምስክርነት' : 'Trusted by Leading Builders',
                          subtitle: isAm
                              ? 'በአዲስ አበባና በመላው ኢትዮጵያ የሚገኙ ታዋቂ ግንበኞችና ሪልስቴቶች ስለ እኛ የሚናገሩት።'
                              : 'What engineers and project directors across Ethiopia say about our supply reliability.',
                          isAmharic: isAm,
                          isDark: isDark,
                        ),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            'Ovid Construction',
                            'Ovid Tin and Nail Manufacturing',
                            'Tracon Real Estate',
                            'Beaeka Trading',
                            'SAMBEK Real Estate',
                            'ENY Real Estate',
                            'OBM Construction',
                            'Dezacon Construction',
                          ].map((company) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                              decoration: BoxDecoration(
                                color: isDark ? AppColors.darkCard : AppColors.lightCard,
                                border: Border.all(
                                  color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(width: 6, height: 6, color: AppColors.redPrimary),
                                  const SizedBox(width: 8),
                                  Text(
                                    company,
                                    style: AppTheme.headingFont(
                                      context,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.3,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 36),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final colCount = isDesktop ? 3 : (constraints.maxWidth > 700 ? 2 : 1);
                            final width = (constraints.maxWidth - (colCount - 1) * 24) / colCount;

                            return Wrap(
                              spacing: 24,
                              runSpacing: 24,
                              children: testimonials.map((t) {
                                return _testimonialCard(context, t, width, isDark, isAm);
                              }).toList(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 5.5 GALLERY PREVIEW
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : (screenWidth > 600 ? 32 : 20),
                  vertical: 60,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1300),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeading(
                          title: isAm ? 'የሥራዎች እና ሳይት አቅርቦት ማሳያ' : 'Operations & Project Gallery',
                          subtitle: isAm
                              ? 'የመጋዘን ክምችት፣ የሳይት ትራንስፖርት እና የግንባታ እቃዎች እንቅስቃሴዎችን በፎቶ ይመልከቱ።'
                              : 'Authentic photos from our warehouse stockyards, heavy delivery fleet, and active site supplies across Ethiopia.',
                          actionLabel: isAm ? 'ሙሉ ጋለሪ ይመልከቱ' : 'View Full Gallery',
                          onActionTap: () => Navigator.of(context).pushNamed('/gallery'),
                          isAmharic: isAm,
                          isDark: isDark,
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final colCount = isDesktop ? 4 : (isTablet ? 2 : 1);
                            final cardWidth = (constraints.maxWidth - (colCount - 1) * 20) / colCount;
                            final previewImages = AppAssets.galleryImages.take(4).toList();

                            return Wrap(
                              spacing: 20,
                              runSpacing: 20,
                              children: previewImages.map((imgPath) {
                                final isFirst = imgPath == AppAssets.galleryFirst;
                                return InkWell(
                                  onTap: () => Navigator.of(context).pushNamed('/gallery'),
                                  borderRadius: BorderRadius.circular(6),
                                  child: Container(
                                    width: cardWidth,
                                    height: 220,
                                    decoration: BoxDecoration(
                                      color: isDark ? AppColors.darkCard : AppColors.lightCard,
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: isFirst
                                            ? AppColors.redPrimary
                                            : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                                        width: isFirst ? 1.8 : 1.0,
                                      ),
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child: Stack(
                                      children: [
                                        Positioned.fill(
                                          child: Image.asset(imgPath, fit: BoxFit.cover),
                                        ),
                                        if (isFirst)
                                          Positioned(
                                            top: 10,
                                            left: 10,
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: AppColors.redPrimary,
                                                borderRadius: BorderRadius.circular(3),
                                              ),
                                              child: Text(
                                                isAm ? 'ዋና ማሳያ' : 'SPOTLIGHT',
                                                style: const TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w900,
                                                  color: Colors.white,
                                                  letterSpacing: 0.8,
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 6. ABOUT TEASER
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : (screenWidth > 600 ? 32 : 20),
                  vertical: 70,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1300),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
                        border: Border.all(
                          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                        ),
                      ),
                      padding: EdgeInsets.all(isDesktop ? 48 : 24),
                      child: isDesktop
                          ? Row(
                              children: [
                                Expanded(
                                  flex: 6,
                                  child: _aboutTeaserText(context, isDark, isAm, appState),
                                ),
                                const SizedBox(width: 48),
                                Expanded(
                                  flex: 4,
                                  child: _aboutTeaserStats(context, isDark, isAm),
                                ),
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _aboutTeaserText(context, isDark, isAm, appState),
                                const SizedBox(height: 32),
                                _aboutTeaserStats(context, isDark, isAm),
                              ],
                            ),
                    ),
                  ),
                ),
              ),

              // 7. CTA BANNER
              Container(
                width: double.infinity,
                color: AppColors.redPrimary,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : 24,
                  vertical: 50,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                appState.tr('bannerTitle'),
                                style: AppTheme.headingFont(
                                  context,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.pureWhite,
                                  isAmharic: isAm,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                appState.tr('bannerSubtitle'),
                                style: const TextStyle(
                                  fontSize: 15,
                                  color: Colors.white70,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 24),
                        ElevatedButton(
                          onPressed: () => Navigator.of(context).pushNamed('/quote'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.pureBlack,
                            foregroundColor: AppColors.pureWhite,
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                          ),
                          child: Text(
                            appState.tr('bannerCta'),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 8. UNIVERSAL FOOTER
              const AppFooter(),
            ] else ...[
              // Dedicated Native Mobile App Home Dashboard
              _buildAppHomeHero(context, isDark, isAm, appState),
              _buildAppUtilitiesGrid(context, appState, isDark, isAm),

              // Popular Materials Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isAm ? 'ታዋቂ የኮንስትራክሽን እቃዎች' : 'POPULAR MATERIALS',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.1,
                            color: AppColors.redPrimary,
                          ),
                        ),
                        TextButton(
                          onPressed: () => appState.setMobileTab(1),
                          child: Text(
                            isAm ? 'ሁሉንም እይ' : 'View All',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: popularProducts.take(6).map((prod) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: SizedBox(
                              width: 170,
                              child: ProductCard(
                                product: prod,
                                isCompact: true,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),

              // Categories Quick Access Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isAm ? 'ምድቦች በቅርንጫፍ' : 'SHOP BY CATEGORY',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                        color: AppColors.redPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: ProductRepository.categories.map((cat) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: SizedBox(
                              width: 160,
                              child: _categoryCard(context, cat, 160, isDark, isAm, appState),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),

              // Contractor Direct Hotline Banner
              Container(
                width: double.infinity,
                margin: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.redPrimary,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.support_agent, color: Colors.white, size: 32),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isAm ? 'ለኮንትራክተሮች የድጋፍ መስመር' : 'Contractor Support Hotline',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            isAm ? 'ለትላልቅ ግንባታዎች ቀጥታ ስርጭት እና ቅናሽ' : 'Direct dispatch & wholesale project support',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => appState.setMobileTab(2),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.redPrimary,
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                      child: Text(
                        isAm ? 'ጥያቄ' : 'RFQ',
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 90),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAppHomeHero(
    BuildContext context,
    bool isDark,
    bool isAm,
    AppState appState,
  ) {
    return Container(
      width: double.infinity,
      color: isDark ? AppColors.darkBackground : const Color(0xFFF0F0F0),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Architectural Red Pill
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                color: AppColors.redPrimary,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.bolt, size: 12, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      isAm ? 'ቀጥታ የፋብሪካ አቅርቦት' : 'DIRECT FACTORY DISPATCH',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                ),
                child: Text(
                  isAm ? 'አዲስ አበባ እና ክልሎች' : 'ADDIS ABABA & REGIONS',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // High-impact mobile title
          Text(
            isAm
                ? 'ፕሪሚየም የኮንስትራክሽን ዕቃዎች ለግንባታዎ'
                : 'Certified Construction Materials for Your Site',
            style: AppTheme.headingFont(
              context,
              fontSize: 22,
              fontWeight: FontWeight.w900,
              height: 1.25,
              color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
              isAmharic: isAm,
            ),
          ),
          const SizedBox(height: 14),

          // Mobile App Search Bar (1-tap jump to catalog search)
          InkWell(
            onTap: () => appState.setMobileTab(1),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.white,
                border: Border.all(
                  color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, size: 20, color: AppColors.redPrimary),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      isAm
                          ? 'ሲሚንቶ፣ ፌሮ፣ ቆርቆሮ፣ ሴራሚክ ይፈልጉ...'
                          : 'Search cement, rebar, roofing, tiles...',
                      style: TextStyle(
                        fontSize: 13,
                        color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    color: AppColors.redPrimary.withValues(alpha: 0.12),
                    child: Text(
                      isAm ? 'ፈልግ' : 'Browse',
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
          ),
          const SizedBox(height: 16),

          // Quick Category Pills
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _quickCatPill(context, appState, 'roofing', isAm ? 'ቆርቆሮ' : 'Roofing', Icons.roofing, isDark),
                const SizedBox(width: 8),
                _quickCatPill(context, appState, 'structural-steel', isAm ? 'መዋቅራዊ ብረት' : 'Steel', Icons.view_in_ar, isDark),
                const SizedBox(width: 8),
                _quickCatPill(context, appState, 'rebar', isAm ? 'ፌሮ' : 'Rebar', Icons.line_weight, isDark),
                const SizedBox(width: 8),
                _quickCatPill(context, appState, 'cement', isAm ? 'ሲሚንቶ' : 'Cement', Icons.inventory_2_outlined, isDark),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Contractor RFQ Banner
          InkWell(
            onTap: () => appState.setMobileTab(2), // Jump to Quote tab
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : Colors.white,
                border: Border(
                  left: const BorderSide(color: AppColors.redPrimary, width: 3),
                  top: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                  right: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                  bottom: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.request_quote_outlined, color: AppColors.redPrimary, size: 24),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isAm ? 'የኮንትራክተር የዋጋ መጠየቂያ (RFQ)' : 'Contractor Project Estimate (BoQ)',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                          ),
                        ),
                        Text(
                          isAm ? 'ቀጥታ የፋብሪካ የጅምላ ዋጋ በደቂቃዎች ውስጥ' : 'Direct wholesale commercial pricing',
                          style: TextStyle(
                            fontSize: 11,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.redPrimary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickCatPill(
    BuildContext context,
    AppState appState,
    String catId,
    String label,
    IconData icon,
    bool isDark,
  ) {
    return InkWell(
      onTap: () {
        appState.setSelectedCategory(catId);
        appState.setMobileTab(1);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          border: Border.all(
            color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: AppColors.redPrimary),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _heroContent(
    BuildContext context,
    bool isDark,
    bool isAm,
    AppState appState,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top architectural badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            border: Border.all(color: AppColors.redPrimary, width: 1.5),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 6, height: 6, color: AppColors.redPrimary),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  isAm
                      ? 'የኢትዮጵያ ቀዳሚ የኮንስትራክሽን ዕቃዎች አቅራቢ'
                      : 'ETHIOPIA’S PREMIER CONSTRUCTION SUPPLIER',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.redPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Main Headline
        Text(
          appState.tr('heroHeadline'),
          style: AppTheme.headingFont(
            context,
            fontSize: 44,
            fontWeight: FontWeight.w900,
            height: 1.1,
            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
            isAmharic: isAm,
          ),
        ),
        const SizedBox(height: 20),

        // Subtitle
        Text(
          appState.tr('heroSubhead'),
          style: TextStyle(
            fontSize: 17,
            height: 1.6,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 36),

        // CTA Buttons
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pushNamed('/products'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(appState.tr('ctaBrowseProducts')),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward, size: 18),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pushNamed('/quote'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
              ),
              child: Text(appState.tr('ctaRequestQuote')),
            ),
          ],
        ),
        const SizedBox(height: 40),

        // Key Trust Badges
        Row(
          children: [
            _trustPill(context, appState.tr('trustBadgeGuarantee'), isDark),
            const SizedBox(width: 16),
            _trustPill(context, appState.tr('trustBadgeFastSite'), isDark),
          ],
        ),
      ],
    );
  }

  Widget _buildAppUtilitiesGrid(BuildContext context, AppState appState, bool isDark, bool isAm) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAm ? 'ፈጣን አገልግሎቶች እና መሳሪያዎች' : 'QUICK APP SERVICES',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.1,
              color: AppColors.redPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _appUtilityCard(
                  context,
                  icon: Icons.request_quote_outlined,
                  title: isAm ? 'የዋጋ መጠየቂያ (RFQ)' : 'Request Quote',
                  subtitle: isAm ? 'የጅምላ ዋጋ ስሌት' : 'Wholesale BoQ',
                  onTap: () => appState.setMobileTab(2),
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _appUtilityCard(
                  context,
                  icon: Icons.calculate_outlined,
                  title: isAm ? 'የዋጋ ማሰሊያ' : 'Cost Calculator',
                  subtitle: isAm ? 'ግንባታ እቃዎች ስሌት' : 'Estimate Cost',
                  onTap: () => MaterialCalculatorDialog.show(context),
                  isDark: isDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _appUtilityCard(
                  context,
                  icon: Icons.verified_outlined,
                  title: isAm ? 'ደረሰኝ ማረጋገጫ' : 'Verify Receipt',
                  subtitle: 'Verify.ET Live',
                  onTap: () => VerifyEtStandaloneDialog.show(context),
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _appUtilityCard(
                  context,
                  icon: Icons.location_on_outlined,
                  title: isAm ? 'መጋዘኖችና ቅርንጫፎች' : 'Depots & Hubs',
                  subtitle: isAm ? 'ቦሌ፣ መርካቶ' : 'Bole, Merkato',
                  onTap: () => Navigator.of(context).pushNamed('/branches'),
                  isDark: isDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _appUtilityCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              color: AppColors.redPrimary.withValues(alpha: 0.12),
              child: Icon(icon, color: AppColors.redPrimary, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _trustPill(BuildContext context, String text, bool isDark) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.check_circle, size: 16, color: AppColors.redPrimary),
        const SizedBox(width: 6),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }

  Widget _valueCard(
    BuildContext context, {
    required double width,
    required IconData icon,
    required String title,
    required String desc,
    required bool isDark,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            color: AppColors.redSubtle,
            child: Icon(icon, color: AppColors.redPrimary, size: 28),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: AppTheme.headingFont(
              context,
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            desc,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryCard(
    BuildContext context,
    dynamic cat,
    double width,
    bool isDark,
    bool isAm,
    AppState appState,
  ) {
    return SizedBox(
      width: width,
      height: 260,
      child: InkWell(
        onTap: () {
          appState.setSelectedCategory(cat.id);
          if (appState.isMobileAppMode) {
            appState.setMobileTab(1);
          } else {
            Navigator.of(context).pushNamed('/products');
          }
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppProductImage(
              imagePath: cat.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (ctx, err, stack) => Container(color: Colors.grey.shade900),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.pureBlack.withValues(alpha: 0.1),
                    AppColors.pureBlack.withValues(alpha: 0.85),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.bottomLeft,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: width > 40 ? width - 28 : 200),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        color: AppColors.redPrimary,
                        child: Text(
                          '${cat.itemCount} ${isAm ? "ዕቃዎች" : "MATERIALS"}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        cat.getName(appState.currentLanguage),
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.pureWhite,
                          isAmharic: isAm,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        cat.getDescription(appState.currentLanguage),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _testimonialCard(
    BuildContext context,
    dynamic t,
    double width,
    bool isDark,
    bool isAm,
  ) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: List.generate(
                  5,
                  (idx) => const Icon(Icons.star, size: 16, color: AppColors.starGold),
                ),
              ),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  color: AppColors.success.withValues(alpha: 0.12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.verified, size: 12, color: AppColors.success),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          isAm ? 'የተረጋገጠ አጋር' : 'VERIFIED PARTNER',
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            color: AppColors.success,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            '"${t.getComment(isAm ? 'am' : 'en')}"',
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 20),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 14),
          Text(
            t.authorName,
            style: AppTheme.headingFont(
              context,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            t.companyOrRole,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.redPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _aboutTeaserText(
    BuildContext context,
    bool isDark,
    bool isAm,
    AppState appState,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: appState.tr('aboutTeaserTitle'),
          isAmharic: isAm,
          isDark: isDark,
        ),
        Text(
          appState.tr('aboutTeaserText'),
          style: TextStyle(
            fontSize: 16,
            height: 1.7,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pushNamed('/about'),
          child: Text(appState.tr('aboutLearnMore')),
        ),
      ],
    );
  }

  Widget _aboutTeaserStats(BuildContext context, bool isDark, bool isAm) {
    return Column(
      children: [
        _statBox(
          context,
          '5,000+',
          isAm ? 'በአዲስ አበባ የተጠናቀቁ ፕሮጀክቶች' : 'Commercial & Residential Sites',
          isDark,
        ),
        const SizedBox(height: 16),
        _statBox(
          context,
          '100%',
          isAm ? 'የፋብሪካና የላብራቶሪ ሰርተፊኬት' : 'Certified Factory Batch Testing',
          isDark,
        ),
        const SizedBox(height: 16),
        _statBox(
          context,
          '24/7',
          isAm ? 'ቀጥታ የሳይት ማጓጓዣ ሎጂስቲክስ' : 'Direct Dispatch Fleet Support',
          isDark,
        ),
      ],
    );
  }

  Widget _statBox(BuildContext context, String value, String label, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Row(
        children: [
          Text(
            value,
            style: AppTheme.headingFont(
              context,
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: AppColors.redPrimary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
