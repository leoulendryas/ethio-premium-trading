import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/section_heading.dart';

class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isApp = appState.isMobileAppMode;

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: isAm ? 'ሕጋዊ መረጃዎችና ውል' : 'Legal & Privacy Terms',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
            )
          : const AppHeader(activeRoute: '/legal'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/legal'),
      body: SingleChildScrollView(
        child: Column(
          children: [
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
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: Text(
                      isAm ? 'ሕጋዊ መረጃዎችና የአገልግሎት ውል' : 'Legal & Terms of Service',
                      style: AppTheme.headingFont(
                        context,
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        isAmharic: isAm,
                      ),
                    ),
                  ),
                ),
              ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 14 : 20),
                vertical: isApp ? 16 : 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionHeading(
                        title: appState.tr('termsOfService'),
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _legalBlock(
                        context,
                        title: isAm ? '1. የትዕዛዝ ማረጋገጫና አቅርቦት' : '1. Order Acceptance & Site Delivery',
                        content: isAm
                            ? 'በኢትዮ ፕሪሚየም ትሬዲንግ በኩል የሚደረጉ ትዕዛዞች በሙሉ በቴሌብር (0952161601)፣ በCBE (1000798561859) ወይም በተረጋገጠ የባንክ ክፍያ ከተፈጸመ በኋላ ወይም በጽሑፍ የተረጋገጠ የፕሮፎርማ ስምምነት ሲኖር ተግባራዊ ይሆናሉ። የሳይት አድራሻና የመኪና መግቢያ ምቹነት በደንበኛው መረጋገጥ አለበት።'
                            : 'All orders submitted through Ethio Premium Trading are processed upon confirmed payment verification through Telebirr (0952161601), Commercial Bank of Ethiopia - CBE (1000798561859), or authorized commercial credit agreements. Customers are responsible for ensuring jobsite accessibility for 20 to 40-ton multi-axle freight vehicles.',
                        isDark: isDark,
                      ),
                      _legalBlock(
                        context,
                        title: isAm ? '2. የጥራት ደረጃና የፍተሻ መብት' : '2. Quality Guarantee & Inspection Rights',
                        content: isAm
                            ? 'ሁሉም የሕንፃ ብረቶችና ሲሚንቶዎች የኢትዮጵያ ደረጃዎች ኤጀንሲ ሰርተፊኬት ይዘው ይቀርባሉ። ደንበኞች ዕቃው ሳይት ላይ ከመራገፉ በፊት ናሙና ወስደው የመፈተሽ ሙሉ መብት አላቸው።'
                            : 'All structural rebar and cements are certified by the Ethiopian Conformity Assessment Enterprise (ECAE). Site engineers reserve the right to inspect factory batch tags and collect cylinder crush test samples upon truck arrival.',
                        isDark: isDark,
                      ),
                      const SizedBox(height: 32),
                      SectionHeading(
                        title: appState.tr('privacyPolicy'),
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _legalBlock(
                        context,
                        title: isAm ? '3. የደንበኞች መረጃ ጥበቃ' : '3. Customer Data & Privacy',
                        content: isAm
                            ? 'የደንበኞች ስልክ፣ ኢሜይልና የሳይት አድራሻ ለትዕዛዝ ማጓጓዣና ለሂሳብ ደረሰኝ አገልግሎት ብቻ የሚውል ሲሆን ለሶስተኛ ወገን አይተላለፍም። የክፍያ መረጃዎች በከፍተኛ የባንክና የቴሌኮም የደህንነት ስርዓት የተጠበቁ ናቸው።'
                            : 'Ethio Premium Trading values commercial client confidentiality. Contact information and site addresses are strictly used for delivery coordination, invoicing, and order status updates. Payment details are handled securely through verified banking and telecom networks.',
                        isDark: isDark,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : const Color(0xFFFFF7F6),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: AppColors.redPrimary.withValues(alpha: 0.3)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              isAm
                                  ? 'ለጉግል ፕሌይ ስቶር እና ለተሟላ የውሂብ አያያዝ መመሪያ'
                                  : 'Comprehensive App Privacy & Google Play Store Policy',
                              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              isAm
                                  ? 'የተጠቃሚ መረጃ አሰባሰብ፣ የአንድሮይድ ፍቃዶች እና የተጠቃሚ መረጃን የመሰረዝ (Data Deletion) መብትን የሚመለከተውን የተሟላ ዝርዝር ይመልከቱ።'
                                  : 'Read our full user data policy, permission explanations, and user data deletion procedures compliant with Google Play standards.',
                              style: TextStyle(
                                fontSize: 13,
                                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                              ),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: () => Navigator.of(context).pushNamed('/privacy'),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: AppColors.redPrimary),
                                foregroundColor: AppColors.redPrimary,
                              ),
                              icon: const Icon(Icons.privacy_tip_outlined, size: 18),
                              label: Text(isAm ? 'የተሟላ የግላዊነት ፖሊሲ ገጽ' : 'View Full Privacy Policy'),
                            ),
                          ],
                        ),
                      ),
                    ],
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

  Widget _legalBlock(BuildContext context, {required String title, required String content, required bool isDark}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          Text(
            content,
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
