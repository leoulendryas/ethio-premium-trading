import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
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

    return Scaffold(
      appBar: const AppHeader(activeRoute: '/about'),
      endDrawer: const AppDrawer(activeRoute: '/about'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Banner
            Container(
              width: double.infinity,
              color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 24,
                vertical: 60,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        color: AppColors.redPrimary,
                        child: Text(
                          isAm ? 'ስለ ድርጅታችን' : 'WHO WE ARE',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        isAm ? 'ስለ ኢትዮ ፕሪሚየም ትሬዲንግ' : 'About Ethio Premium Trading',
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          isAmharic: isAm,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        isAm
                            ? 'ከመሰረት እስከ ጣሪያ — በአዲስ አበባና በመላው ኢትዮጵያ ለሚገኙ ግንባታዎች ጥራት ያለው ግብዓት በታማኝነት እናቀርባለን።'
                            : 'From foundation to finish — powering Ethiopia’s skyline with uncompromising structural integrity.',
                        style: TextStyle(
                          fontSize: 17,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Our Story Editorial Section
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 60,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: isDesktop
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 6,
                              child: _storyText(context, isDark, isAm),
                            ),
                            const SizedBox(width: 60),
                            Expanded(
                              flex: 5,
                              child: _storyVisual(context, isDark, isAm),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            _storyText(context, isDark, isAm),
                            const SizedBox(height: 40),
                            _storyVisual(context, isDark, isAm),
                          ],
                        ),
                ),
              ),
            ),

            // Why Choose Us (Value propositions)
            Container(
              width: double.infinity,
              color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 60,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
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
                          final cardWidth = isDesktop
                              ? (constraints.maxWidth - 20) / 2
                              : constraints.maxWidth;

                          return Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            children: [
                              _aboutValuePillar(
                                context,
                                width: cardWidth,
                                icon: Icons.verified_user_outlined,
                                title: appState.tr('vp1Title'),
                                desc: appState.tr('vp1Desc'),
                                isDark: isDark,
                              ),
                              _aboutValuePillar(
                                context,
                                width: cardWidth,
                                icon: Icons.schedule_outlined,
                                title: appState.tr('vp2Title'),
                                desc: appState.tr('vp2Desc'),
                                isDark: isDark,
                              ),
                              _aboutValuePillar(
                                context,
                                width: cardWidth,
                                icon: Icons.apartment_outlined,
                                title: appState.tr('vp3Title'),
                                desc: appState.tr('vp3Desc'),
                                isDark: isDark,
                              ),
                              _aboutValuePillar(
                                context,
                                width: cardWidth,
                                icon: Icons.account_balance_wallet_outlined,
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

            // Quality Testing Credentials
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 60,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Container(
                    padding: const EdgeInsets.all(36),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : AppColors.lightCard,
                      border: Border.all(color: AppColors.redPrimary, width: 1.5),
                    ),
                    child: Column(
                      children: [
                        Text(
                          isAm
                              ? 'ጥብቅ የጥራት ደረጃዎችና የላብራቶሪ ሰርተፊኬት'
                              : 'Conformity Assessment & Lab Certifications',
                          textAlign: TextAlign.center,
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          isAm
                              ? 'እያንዳንዱ ወደ ሳይት የሚላክ የሲሚንቶና የብረት ሎት የኢትዮጵያ ደረጃዎች ኤጀንሲ (ECAE) እና የዓለም አቀፍ ASTM/EN መስፈርቶችን የሚያሟላ መሆኑ በላብራቶሪ ይረጋገጣል።'
                              : 'Every single batch of rebar and cement shipped by Ethio Premium Trading is backed by verified mill test certificates and 28-day concrete cylinder crush results complying with ECAE standards.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.6,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                        const SizedBox(height: 28),
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            ElevatedButton(
                              onPressed: () => Navigator.of(context).pushNamed('/quote'),
                              child: Text(appState.tr('ctaRequestQuote')),
                            ),
                            OutlinedButton(
                              onPressed: () => Navigator.of(context).pushNamed('/contact'),
                              child: Text(appState.tr('navContact')),
                            ),
                          ],
                        ),
                      ],
                    ),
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

  Widget _storyText(BuildContext context, bool isDark, bool isAm) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(
          title: isAm ? 'የእኛ ታሪክና ዓላማ' : 'Our Story',
          isAmharic: isAm,
          isDark: isDark,
        ),
        Text(
          isAm
              ? 'ኢትዮ ፕሪሚየም ትሬዲንግ የተመሰረተው በአዲስ አበባና በመላው ኢትዮጵያ ለሚገኙ ግንበኞችና ኮንትራክተሮች አስተማማኝና ጥራት ያላቸውን የግንባታ ግብዓቶች ያለምንም መስተጓጎል ለማቅረብ ነው።'
              : 'Ethio Premium Trading was founded to give contractors and builders across Ethiopia a reliable source for premium construction materials — from foundation to finish. We work with trusted domestic and international suppliers to bring consistent quality, fair pricing, and materials you can count on.',
          style: TextStyle(
            fontSize: 16,
            height: 1.7,
            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          isAm
              ? 'በአዲስ አበባ ፈጣን እድገት ውስጥ የግንባታ እቃዎች መዘግየት ፕሮጀክቶችን ለከፍተኛ ኪሳራ እንደሚያጋልጥ እንረዳለን። ስለሆነም በቃሊቲ፣ መርካቶና ቦሌ የሚገኙ ግዙፍ መጋዘኖቻችንን በማስተባበር ፈጣን የሳይት አቅርቦት እንሰጣለን።'
              : 'In Ethiopia’s dynamic construction boom, supply delays cost millions in project overhead. That is why we integrated our own heavy transport logistics and warehousing network in Kality and Merkato to guarantee direct site deliveries within hours of order confirmation.',
          style: TextStyle(
            fontSize: 15,
            height: 1.7,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
      ],
    );
  }

  Widget _storyVisual(BuildContext context, bool isDark, bool isAm) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 220,
            width: double.infinity,
            color: isDark ? AppColors.darkCard : Colors.grey.shade300,
            child: AppProductImage(
              imagePath: AppAssets.productSteelShs,
              fit: BoxFit.cover,
              errorBuilder: (ctx, err, stack) => const Icon(Icons.apartment, size: 48),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Container(width: 8, height: 8, color: AppColors.redPrimary),
              const SizedBox(width: 10),
              Text(
                isAm ? 'ከፍተኛ የአቅርቦት አቅም' : 'Direct Fleet & Heavy Crane Access',
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            isAm
                ? 'በየቀኑ በመቶዎች የሚቆጠሩ ቶን ብረትና በሺዎች የሚቆጠሩ ኩንታል ሲሚንቶዎችን ወደ ሳይቶች እናጓጉዛለን።'
                : 'Deploying daily dispatches of high-grade rebar, ordinary Portland cement, and premium finishing tiles across all Addis Ababa sub-cities.',
            style: TextStyle(
              fontSize: 12,
              height: 1.5,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _aboutValuePillar(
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
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: AppColors.redPrimary,
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.headingFont(context, fontSize: 16, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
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
          ),
        ],
      ),
    );
  }
}
