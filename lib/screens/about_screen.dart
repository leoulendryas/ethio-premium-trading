import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/app_product_image.dart';
import '../widgets/section_heading.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final isTablet = screenWidth >= 640 && screenWidth < 1024;
    final isApp = appState.isMobileAppMode;
    final contentPadding = EdgeInsets.symmetric(
      horizontal: screenWidth > 1200 ? 60 : (screenWidth > 600 ? 32 : (isApp ? 14 : 18)),
      vertical: isApp ? 20 : (screenWidth > 600 ? 60 : 40),
    );

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: isAm ? 'ስለ እኛ' : 'About Us',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
            )
          : const AppHeader(activeRoute: '/about'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/about'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ==========================================
            // 1. ABOUT US (Hero - Website only)
            // ==========================================
            if (!isApp)
              _buildAboutUsHero(context, appState, isDark, isAm, screenWidth),

            // ==========================================
            // 2. WHO WE ARE
            // ==========================================
            Container(
              padding: contentPadding,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1140),
                  child: _buildWhoWeAreSection(context, appState, isDark, isAm, isDesktop),
                ),
              ),
            ),

            // ==========================================
            // 3 & 4. OUR MISSION & OUR VISION
            // ==========================================
            Container(
              width: double.infinity,
              color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
              padding: contentPadding,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1140),
                  child: _buildMissionAndVisionSection(context, appState, isDark, isAm, isDesktop || isTablet),
                ),
              ),
            ),

            // ==========================================
            // 5. CORE VALUES
            // ==========================================
            Container(
              padding: contentPadding,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1140),
                  child: _buildCoreValuesSection(context, appState, isDark, isAm, screenWidth),
                ),
              ),
            ),

            // ==========================================
            // 6. WHY CHOOSE US
            // ==========================================
            Container(
              width: double.infinity,
              color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
              padding: contentPadding,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1140),
                  child: _buildWhyChooseUsSection(context, appState, isDark, isAm, screenWidth),
                ),
              ),
            ),

            // ==========================================
            // 7. OUR COMMITMENT TO QUALITY
            // ==========================================
            Container(
              padding: contentPadding,
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1140),
                  child: _buildCommitmentToQualitySection(context, appState, isDark, isAm, screenWidth),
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

  // -------------------------------------------------------------
  // 1. About Us (Hero)
  // -------------------------------------------------------------
  Widget _buildAboutUsHero(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    double screenWidth,
  ) {
    return Container(
      width: double.infinity,
      color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth > 1200 ? 60 : 24,
        vertical: screenWidth > 600 ? 64 : 44,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1140),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.redPrimary,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(
                  appState.tr('aboutUsTitle').toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                isAm ? 'ስለ ኢትዮ ፕሪሚየም ትሬዲንግ' : 'About Ethio Premium Trading',
                style: AppTheme.headingFont(
                  context,
                  fontSize: screenWidth < 600 ? 30 : 42,
                  fontWeight: FontWeight.w900,
                  isAmharic: isAm,
                ),
              ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 820),
                child: Text(
                  appState.tr('aboutUsSubtitle'),
                  style: TextStyle(
                    fontSize: screenWidth < 600 ? 15 : 17,
                    height: 1.6,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              // Trust Statistics Badges
              Wrap(
                spacing: 16,
                runSpacing: 12,
                children: [
                  _heroMetricBadge(
                    context,
                    label: isAm ? '5,000+ ግንባታዎች የተሳተፉበት' : '5,000+ Projects Supplied',
                    icon: Icons.check_circle_outline,
                    isDark: isDark,
                  ),
                  _heroMetricBadge(
                    context,
                    label: isAm ? '100% የተረጋገጠ ጥራት' : '100% Verified Quality',
                    icon: Icons.verified_outlined,
                    isDark: isDark,
                  ),
                  _heroMetricBadge(
                    context,
                    label: isAm ? 'ቀጥታ የሳይት አቅርቦት' : 'Site-Direct Logistics',
                    icon: Icons.local_shipping_outlined,
                    isDark: isDark,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _heroMetricBadge(
    BuildContext context, {
    required String label,
    required IconData icon,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.redPrimary),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : AppColors.lightTextPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------
  // 2. Who We Are
  // -------------------------------------------------------------
  Widget _buildWhoWeAreSection(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    bool isDesktop,
  ) {
    final textContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: appState.tr('whoWeAreTitle'),
          isAmharic: isAm,
          isDark: isDark,
        ),
        Text(
          appState.tr('whoWeAreLead'),
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            height: 1.5,
            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          appState.tr('whoWeAreP1'),
          style: TextStyle(
            fontSize: 15,
            height: 1.7,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          appState.tr('whoWeAreP2'),
          style: TextStyle(
            fontSize: 15,
            height: 1.7,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 24),
        // Fast facts grid
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            _factChip(isAm ? 'ቃሊቲና መርካቶ መጋዘኖች' : 'Kality & Merkato Hubs', isDark),
            _factChip(isAm ? 'ቀጥታ የፋብሪካ አጋርነት' : 'Direct Factory Alliances', isDark),
            _factChip(isAm ? 'የከባድ መኪናዎችና ክሬን ስምሪት' : 'Heavy Crane Fleet', isDark),
            _factChip(isAm ? 'የECAE ጥራት ማረጋገጫ' : 'ECAE Lab Tested', isDark),
          ],
        ),
      ],
    );

    final visualContent = Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 230,
            width: double.infinity,
            color: isDark ? AppColors.darkBackground : Colors.grey.shade200,
            child: AppProductImage(
              imagePath: AppAssets.productSteelShs,
              fit: BoxFit.cover,
              errorBuilder: (ctx, err, stack) => const Icon(Icons.apartment, size: 54),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Container(width: 8, height: 8, color: AppColors.redPrimary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  isAm ? 'ቀጥተኛ የሳይት አቅርቦት አቅም' : 'Direct Heavy Logistics & Dispatch',
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            isAm
                ? 'በየቀኑ በመቶዎች የሚቆጠሩ ቶን የፌሮ ብረት፣ በሺዎች የሚቆጠሩ ኩንታል ሲሚንቶና የኢጂኤ ቆርቆሮዎችን ወደ ሳይቶች እናጓጉዛለን።'
                : 'Deploying daily dispatches of certified structural rebar, ordinary Portland cement, and EGA roofing sheets across Addis Ababa and regional zones.',
            style: TextStyle(
              fontSize: 12.5,
              height: 1.5,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );

    if (isDesktop) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 6, child: textContent),
          const SizedBox(width: 50),
          Expanded(flex: 5, child: visualContent),
        ],
      );
    } else {
      return Column(
        children: [
          textContent,
          const SizedBox(height: 36),
          visualContent,
        ],
      );
    }
  }

  Widget _factChip(String text, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check, size: 14, color: AppColors.redPrimary),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------
  // 3 & 4. Our Mission & Our Vision
  // -------------------------------------------------------------
  Widget _buildMissionAndVisionSection(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    bool isWide,
  ) {
    final missionCard = _missionVisionCard(
      context,
      title: appState.tr('ourMissionTitle'),
      desc: appState.tr('ourMissionDesc'),
      icon: Icons.track_changes,
      tag: isAm ? 'ተልዕኮ' : 'MISSION',
      bulletPoints: isAm
          ? [
              'የተረጋገጠ የፌሮ፣ ሲሚንቶና ጣሪያ አቅርቦት',
              'ቀጥታ የፋብሪካ የጅምላ ዋጋ ለኮንትራክተሮች',
              'የፕሮጀክት መዘግየትን የሚያስቀር የሳይት ትራንስፖርት',
            ]
          : [
              '100% Certified structural materials & MTC',
              'Direct factory pricing eliminating markups',
              'Zero downtime through site-direct fleet',
            ],
      isDark: isDark,
    );

    final visionCard = _missionVisionCard(
      context,
      title: appState.tr('ourVisionTitle'),
      desc: appState.tr('ourVisionDesc'),
      icon: Icons.visibility_outlined,
      tag: isAm ? 'ራዕይ' : 'VISION',
      bulletPoints: isAm
          ? [
              'በምስራቅ አፍሪካ ግንባር ቀደም የግንባታ አቅርቦት መረብ',
              'ዲጂታልና ቀልጣፋ የትዕዛዝ አሰጣጥ ሥርዓት',
              'ለዘመናት የሚቆዩ ጠንካራ መዋቅሮችን መገንባት',
            ]
          : [
              'East Africa’s most trusted building network',
              'Modernized digital BOQ & ordering workflows',
              'Durable infrastructure built for generations',
            ],
      isDark: isDark,
    );

    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: missionCard),
          const SizedBox(width: 24),
          Expanded(child: visionCard),
        ],
      );
    } else {
      return Column(
        children: [
          missionCard,
          const SizedBox(height: 24),
          visionCard,
        ],
      );
    }
  }

  Widget _missionVisionCard(
    BuildContext context, {
    required String title,
    required String desc,
    required IconData icon,
    required String tag,
    required List<String> bulletPoints,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                color: AppColors.redPrimary,
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.redPrimary),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(
                  tag,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: AppColors.redPrimary,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: AppTheme.headingFont(
              context,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            desc,
            style: TextStyle(
              fontSize: 14.5,
              height: 1.65,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
          const SizedBox(height: 20),
          const Divider(height: 1),
          const SizedBox(height: 16),
          ...bulletPoints.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 4),
                    child: Icon(Icons.arrow_right_alt, size: 16, color: AppColors.redPrimary),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      point,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // -------------------------------------------------------------
  // 5. Core Values
  // -------------------------------------------------------------
  Widget _buildCoreValuesSection(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    double screenWidth,
  ) {
    final values = [
      {
        'icon': Icons.handshake_outlined,
        'title': appState.tr('valIntegrityTitle'),
        'desc': appState.tr('valIntegrityDesc'),
      },
      {
        'icon': Icons.verified_outlined,
        'title': appState.tr('valQualityTitle'),
        'desc': appState.tr('valQualityDesc'),
      },
      {
        'icon': Icons.local_shipping_outlined,
        'title': appState.tr('valReliabilityTitle'),
        'desc': appState.tr('valReliabilityDesc'),
      },
      {
        'icon': Icons.shield_outlined,
        'title': appState.tr('valSafetyTitle'),
        'desc': appState.tr('valSafetyDesc'),
      },
      {
        'icon': Icons.people_outline,
        'title': appState.tr('valCustomerTitle'),
        'desc': appState.tr('valCustomerDesc'),
      },
      {
        'icon': Icons.eco_outlined,
        'title': appState.tr('valSustainabilityTitle'),
        'desc': appState.tr('valSustainabilityDesc'),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: appState.tr('coreValuesTitle'),
          isAmharic: isAm,
          isDark: isDark,
        ),
        Text(
          appState.tr('coreValuesSubtitle'),
          style: TextStyle(
            fontSize: 15,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 28),
        LayoutBuilder(
          builder: (context, constraints) {
            final double cardWidth;
            if (screenWidth >= 1024) {
              cardWidth = (constraints.maxWidth - 40) / 3;
            } else if (screenWidth >= 640) {
              cardWidth = (constraints.maxWidth - 20) / 2;
            } else {
              cardWidth = constraints.maxWidth;
            }

            return Wrap(
              spacing: 20,
              runSpacing: 20,
              children: values.map((val) {
                return Container(
                  width: cardWidth,
                  padding: const EdgeInsets.all(22),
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
                        color: AppColors.redPrimary,
                        child: Icon(val['icon'] as IconData, color: Colors.white, size: 22),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        val['title'] as String,
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        val['desc'] as String,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.55,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  // -------------------------------------------------------------
  // 6. Why Choose Us
  // -------------------------------------------------------------
  Widget _buildWhyChooseUsSection(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    double screenWidth,
  ) {
    final pillars = [
      {
        'icon': Icons.savings_outlined,
        'title': appState.tr('wcu1Title'),
        'desc': appState.tr('wcu1Desc'),
      },
      {
        'icon': Icons.bolt_outlined,
        'title': appState.tr('wcu2Title'),
        'desc': appState.tr('wcu2Desc'),
      },
      {
        'icon': Icons.warehouse_outlined,
        'title': appState.tr('wcu3Title'),
        'desc': appState.tr('wcu3Desc'),
      },
      {
        'icon': Icons.calculate_outlined,
        'title': appState.tr('wcu4Title'),
        'desc': appState.tr('wcu4Desc'),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: appState.tr('whyChooseUsTitle'),
          isAmharic: isAm,
          isDark: isDark,
        ),
        Text(
          appState.tr('whyChooseUsSubtitle'),
          style: TextStyle(
            fontSize: 15,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        const SizedBox(height: 28),
        LayoutBuilder(
          builder: (context, constraints) {
            final double cardWidth = screenWidth >= 900
                ? (constraints.maxWidth - 20) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: 20,
              runSpacing: 20,
              children: pillars.map((pillar) {
                return Container(
                  width: cardWidth,
                  padding: const EdgeInsets.all(24),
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
                        padding: const EdgeInsets.all(12),
                        color: AppColors.redPrimary,
                        child: Icon(pillar['icon'] as IconData, color: Colors.white, size: 24),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pillar['title'] as String,
                              style: AppTheme.headingFont(
                                context,
                                fontSize: 16.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              pillar['desc'] as String,
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.55,
                                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }

  // -------------------------------------------------------------
  // 7. Our Commitment to Quality
  // -------------------------------------------------------------
  Widget _buildCommitmentToQualitySection(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    double screenWidth,
  ) {
    final qualityItems = [
      {
        'title': appState.tr('qualityPillar1Title'),
        'desc': appState.tr('qualityPillar1Desc'),
        'icon': Icons.assignment_turned_in_outlined,
      },
      {
        'title': appState.tr('qualityPillar2Title'),
        'desc': appState.tr('qualityPillar2Desc'),
        'icon': Icons.science_outlined,
      },
      {
        'title': appState.tr('qualityPillar3Title'),
        'desc': appState.tr('qualityPillar3Desc'),
        'icon': Icons.straighten_outlined,
      },
      {
        'title': appState.tr('qualityPillar4Title'),
        'desc': appState.tr('qualityPillar4Desc'),
        'icon': Icons.security_outlined,
      },
    ];

    return Container(
      padding: EdgeInsets.all(screenWidth < 600 ? 24 : 36),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: AppColors.redPrimary, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                color: AppColors.redPrimary,
                child: Text(
                  isAm ? 'የጥራት ዋስትና' : 'QUALITY ASSURANCE',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Icon(Icons.verified, color: AppColors.redPrimary, size: 20),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            appState.tr('commitmentToQualityTitle'),
            style: AppTheme.headingFont(
              context,
              fontSize: screenWidth < 600 ? 24 : 30,
              fontWeight: FontWeight.w900,
              isAmharic: isAm,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            appState.tr('commitmentToQualitySubtitle'),
            style: TextStyle(
              fontSize: 15,
              height: 1.6,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
          const SizedBox(height: 28),
          LayoutBuilder(
            builder: (context, constraints) {
              final double cardWidth = screenWidth >= 800
                  ? (constraints.maxWidth - 20) / 2
                  : constraints.maxWidth;

              return Wrap(
                spacing: 20,
                runSpacing: 20,
                children: qualityItems.map((item) {
                  return Container(
                    width: cardWidth,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          item['icon'] as IconData,
                          color: AppColors.redPrimary,
                          size: 26,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title'] as String,
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14.5,
                                  color: isDark ? Colors.white : AppColors.lightTextPrimary,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item['desc'] as String,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  height: 1.5,
                                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 32),
          // Action Buttons
          Wrap(
            spacing: 16,
            runSpacing: 14,
            children: [
              ElevatedButton.icon(
                onPressed: () => Navigator.of(context).pushNamed('/quote'),
                icon: const Icon(Icons.request_quote_outlined, size: 18),
                label: Text(appState.tr('ctaRequestQuote')),
              ),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pushNamed('/contact'),
                icon: const Icon(Icons.phone_in_talk_outlined, size: 18),
                label: Text(appState.tr('navContact')),
              ),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).pushNamed('/products'),
                icon: const Icon(Icons.grid_view_outlined, size: 18),
                label: Text(appState.tr('ctaBrowseProducts')),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
