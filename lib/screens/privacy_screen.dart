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
import '../widgets/section_heading.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  Future<void> _launchUrl(String urlString) async {
    final uri = Uri.parse(urlString);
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
    final isApp = appState.isMobileAppMode;

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: isAm ? 'የግላዊነት ፖሊሲ' : 'Privacy Policy',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
            )
          : const AppHeader(activeRoute: '/privacy'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/privacy'),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ==========================================
            // 1. Hero Banner (Website Mode)
            // ==========================================
            if (!isApp)
              Container(
                width: double.infinity,
                color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth > 1200 ? 60 : 24,
                  vertical: screenWidth > 600 ? 56 : 40,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Red Architectural Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.redPrimary,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Text(
                            isAm
                                ? 'የጉግል ፕሌይ ስቶር እና የዌብሳይት ህጋዊ ማሟያ'
                                : 'GOOGLE PLAY & WEB COMPLIANCE',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.4,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          isAm ? 'የግላዊነት እና የደህንነት ፖሊሲ' : 'Privacy & User Data Policy',
                          style: AppTheme.headingFont(
                            context,
                            fontSize: screenWidth > 600 ? 40 : 28,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          isAm
                              ? 'ለኢትዮ ፕሪሚየም ትሬዲንግ አንድሮይድ መተግበሪያ (com.ethiopremium.ethio_premium_construction) እና ድረ-ገጽ'
                              : 'Official privacy governance for Ethio Premium Trading Android App (com.ethiopremium.ethio_premium_construction) and web platform.',
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.5,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // ==========================================
            // 2. Main Content Sections
            // ==========================================
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 16 : 24),
                vertical: isApp ? 16 : 44,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Identification Summary Card (Architectural sharp border)
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 28),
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
                              children: [
                                const Icon(Icons.verified_outlined, color: AppColors.redPrimary, size: 22),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    isAm ? 'የመተግበሪያ ህጋዊ መረጃ' : 'Application Identification & Governance',
                                    style: AppTheme.headingFont(
                                      context,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      isAmharic: isAm,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                            const SizedBox(height: 12),
                            _metaRow(context, isAm ? 'ድርጅት' : 'Entity', 'Ethio Premium Trading S.C.', isDark, isAm),
                            _metaRow(context, isAm ? 'የመተግበሪያ ስም' : 'Application', 'Ethio Premium Trading', isDark, isAm),
                            _metaRow(context, isAm ? 'የአንድሮይድ መለያ (Package ID)' : 'Package Name', 'com.ethiopremium.ethio_premium_construction', isDark, isAm),
                            _metaRow(context, isAm ? 'የተከለሰው ቀን' : 'Last Updated', 'October 28, 2026', isDark, isAm),
                            _metaRow(context, isAm ? 'ዋና ድረ-ገጽ' : 'Web URL', 'https://ethiopremiumtrading.com', isDark, isAm),
                          ],
                        ),
                      ),

                      // Section 1: Overview & Scope
                      SectionHeading(
                        title: isAm ? '1. መግቢያ እና ዓላማ' : '1. Overview & Scope',
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _contentBlock(
                        context,
                        title: isAm ? 'የፖሊሲው አስፈላጊነት' : 'Commitment to User Privacy',
                        content: isAm
                            ? 'ኢትዮ ፕሪሚየም ትሬዲንግ አ.ማ. የደንበኞቹን፣ የኮንትራክተሮችንና የመተግበሪያ ተጠቃሚዎችን የግል መረጃ በአግባቡ የመጠበቅ ከፍተኛ ኃላፊነት አለበት። ይህ ፖሊሲ በአንድሮይድ መተግበሪያችን (com.ethiopremium.ethio_premium_construction) እና በድረ-ገጻችን በኩል የሚሰበሰቡ መረጃዎችን፣ አጠቃቀማቸውንና ጥበቃቸውን ያብራራል።'
                            : 'Ethio Premium Trading S.C. operates the web platform and the Android mobile application (com.ethiopremium.ethio_premium_construction). We are strictly committed to safeguarding the privacy, identity, and commercial confidentiality of our customers, builders, contractors, and project managers.',
                        isDark: isDark,
                        isAm: isAm,
                      ),

                      // Section 2: Data Collected
                      const SizedBox(height: 20),
                      SectionHeading(
                        title: isAm ? '2. የምንሰበስባቸው መረጃዎች' : '2. Information We Collect',
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _contentBlock(
                        context,
                        title: isAm ? 'ለግንባታ እቃዎች አቅርቦት የሚያስፈልጉ መረጃዎች' : 'Order & Delivery Data',
                        content: isAm
                            ? '• የግል እና የድርጅት መረጃ፡ የደንበኛ ሙሉ ስም፣ የስራ ተቋራጭ ስም፣ ስልክ ቁጥር እና ኢሜይል አድራሻ።\n'
                              '• የሳይት አድራሻና መረጃ፡ የግንባታው ቦታ የሚገኝበት ከተማ፣ ክፍለ ከተማ፣ የመንገድ መጠሪያ እና ከባድ የጭነት መኪናዎች መድረሻ አቅጣጫዎች።\n'
                              '• የትዕዛዝ እና የክፍያ ማረጋገጫ፡ የታዘዙ የግንባታ እቃዎች ዝርዝር (ፌሮ፣ ሲሚንቶ፣ ቆርቆሮ) እና በባንክ (CBE 1000798561859) ወይም በቴሌብር (0952161601) የተፈጸመ የክፍያ ማረጋገጫ ቁጥር (Transaction Reference)።\n'
                              '• የመተግበሪያ አጠቃቀም እና ቴክኒካል መረጃ፡ የመተግበሪያውን ደህንነትና ፍጥነት ለመጠበቅ የሚያገለግሉ አጠቃላይ የስልክ ሞዴል እና የብልሽት ሪፖርቶች።\n\n'
                              'ማስታወሻ፡ ድርጅታችን የደንበኞችን የባንክ ሂሳብ የይለፍ ቃል (Password/PIN) ወይም የክሬዲት ካርድ መረጃ በፍጹም አይጠይቅም ወይም አያስቀምጥም።'
                            : '• Contact Details: Full name, contractor/company name, mobile phone number, and email address provided during checkout or quotation requests.\n'
                              '• Jobsite Delivery Location: Project address, sub-city/zone, landmark descriptions, and accessibility notes required to dispatch 20 to 40-ton freight trucks.\n'
                              '• Transaction References: List of ordered construction supplies, specifications, and bank payment confirmation references (Telebirr reference ID or CBE transfer receipt numbers).\n'
                              '• Diagnostic Data: Anonymized device model, OS version, and crash diagnostic logs strictly utilized to guarantee app stability and performance.\n\n'
                              'Security Notice: We never collect, request, or store bank PIN codes, passwords, or payment cards. All transactions are settled via direct CBE bank deposits or official Telebirr channels.',
                        isDark: isDark,
                        isAm: isAm,
                      ),

                      // Section 3: Device Permissions
                      const SizedBox(height: 20),
                      SectionHeading(
                        title: isAm ? '3. የመተግበሪያው ፈቃዶች (Permissions)' : '3. Device Permissions & Usage',
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _contentBlock(
                        context,
                        title: isAm ? 'የአንድሮይድ ፈቃዶች ማብራሪያ' : 'Android App Permissions Justification',
                        content: isAm
                            ? '1. ኢንተርኔት (INTERNET)፡ ወቅታዊ የፌሮ፣ የሲሚንቶ እና የቆርቆሮ ዋጋዎችን ለማሳየት እና ትዕዛዞችን ለመቀበል።\n'
                              '2. ፋይል እና ፎቶ (Storage / File Picker)፡ ደንበኛው በፈቃደኝነት የባንክ ክፍያ ደረሰኝ ወይም ፕሮፎርማ ፎቶ አያይዞ ለመላክ ሲመርጥ ብቻ።\n'
                              '3. ስልክ መደወያ (Call / URL Launcher)፡ ደንበኛው በቀጥታ ወደ ዋናው የሽያጭ መስመራችን (0952161601) ወይም ዋትስአፕ ለመደወል ሲጫን።'
                            : '1. INTERNET & Network State: Enables the app to load real-time catalog pricing, stock availability, and submit quotation requests.\n'
                              '2. Storage / Photo Library (File Picker): Optional. Only utilized when the user voluntarily selects a payment deposit slip screenshot or proforma PDF to attach to an order.\n'
                              '3. Phone / External App Launcher: Optional. Used strictly to dial the dispatch hotline (0952161601) or connect to official WhatsApp customer service upon the user\'s action.',
                        isDark: isDark,
                        isAm: isAm,
                      ),

                      // Section 4: Data Retention and Deletion
                      const SizedBox(height: 20),
                      SectionHeading(
                        title: isAm ? '4. መረጃን የመሰረዝ መብት (Data Deletion)' : '4. Data Retention & User Deletion Rights',
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 24),
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : const Color(0xFFFFF9F8),
                          border: Border.all(
                            color: AppColors.redPrimary.withValues(alpha: isDark ? 0.4 : 0.6),
                            width: 1.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.delete_forever_outlined, color: AppColors.redPrimary, size: 24),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    isAm
                                        ? 'የጉግል ፕሌይ ስቶር የተጠቃሚ መረጃ መሰረዝ መመሪያ'
                                        : 'Google Play User Data Deletion Compliance',
                                    style: AppTheme.headingFont(
                                      context,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.redPrimary,
                                      isAmharic: isAm,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Text(
                              isAm
                                  ? 'በጉግል ፕሌይ ስቶር መመሪያ መሰረት ማንኛውም ተጠቃሚ የግል መረጃው፣ ስልክ ቁጥሩና የትዕዛዝ ታሪኩ እንዲሰረዝ የመጠየቅ ሙሉ መብት አለው።\n\n'
                                    'መረጃዎ እንዲሰረዝ ለመጠየቅ፡\n'
                                    '1. ወደ sales@ethiopremiumtrading.com "Data Deletion Request" በሚል ርዕስ ስምዎንና ስልክ ቁጥርዎን ጠቅሰው ኢሜይል ይላኩ።\n'
                                    '2. ወይም በስልክ ቁጥራችን 0952161601 ደውለው ለአስተባባሪው ያመልክቱ።\n\n'
                                    'ጥያቄዎ በደረሰን በ14 የስራ ቀናት ውስጥ ከመረጃ ቋታችን ሙሉ በሙሉ ይሰረዛል።'
                                  : 'In compliance with Google Play Developer User Data Policies, every user has the absolute right to inspect, modify, or permanently delete their personal data and order history.\n\n'
                                    'How to request account & data deletion:\n'
                                    '1. Email us at sales@ethiopremiumtrading.com with the subject line "Data Deletion Request", citing your registered name and phone number.\n'
                                    '2. Or call our dispatch desk at +251 952 161601.\n\n'
                                    'All associated personal data and submitted order details will be permanently purged within 14 business days, except for statutory tax invoices required to be retained by Ethiopian commercial regulations.',
                              style: AppTheme.bodyFont(
                                context,
                                fontSize: 14,
                                height: 1.65,
                                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                isAmharic: isAm,
                              ),
                            ),
                            const SizedBox(height: 18),
                            ElevatedButton.icon(
                              onPressed: () => _launchUrl('mailto:sales@ethiopremiumtrading.com?subject=Data%20Deletion%20Request'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.redPrimary,
                                foregroundColor: AppColors.pureWhite,
                                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                              ),
                              icon: const Icon(Icons.mail_outline, size: 18),
                              label: Text(
                                isAm ? 'የመረጃ መሰረዝ ጥያቄ በኢሜይል ላክ' : 'Send Data Deletion Request Email',
                                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Section 5: Third Party Sharing
                      const SizedBox(height: 20),
                      SectionHeading(
                        title: isAm ? '5. መረጃን ለሶስተኛ ወገን ስለማጋራት' : '5. Third-Party Sharing & Disclosure',
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _contentBlock(
                        context,
                        title: isAm ? 'መረጃን ያለመሸጥ ዋስትና' : 'No Data Selling Guarantee',
                        content: isAm
                            ? 'ኢትዮ ፕሪሚየም ትሬዲንግ የደንበኞቹን መረጃ ለማስታወቂያ ወይም ለሶስተኛ ወገን ደላሎች በፍጹም አይሸጥም፤ አያከራይምም። መረጃ የሚጋራው ዕቃውን ወደ ሳይት ለማድረስ ለተመደቡ ህጋዊ የጭነት ሹፌሮች (የሳይት አድራሻ እና ተቀባይ ስልክ ብቻ) እና የባንክ ክፍያን ለማረጋገጥ (ቴሌብር/CBE) ብቻ ነው።'
                            : 'Ethio Premium Trading does not sell, rent, monetize, or trade your personal data to any advertisers or third-party brokers. Data is shared strictly on a need-to-know basis with verified transport drivers (destination site address and receiving contact only) and authorized banking networks to confirm deposit verification.',
                        isDark: isDark,
                        isAm: isAm,
                      ),

                      // Section 6: Children's Privacy & Contact
                      const SizedBox(height: 20),
                      SectionHeading(
                        title: isAm ? '6. የህፃናት ግላዊነት እና እውቂያ' : '6. Children\'s Privacy & Contact',
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _contentBlock(
                        context,
                        title: isAm ? 'የእውቂያ እና የቅሬታ መቀበያ አድራሻ' : 'Official Privacy Inquiries',
                        content: isAm
                            ? 'አገልግሎታችን የተዘጋጀው ለግንባታ ባለሙያዎች እና ለንግድ ማህበረሰብ ብቻ በመሆኑ ከ13 ዓመት በታች ከሆኑ ህፃናት መረጃ አንሰበስብም።\n\n'
                              '• ድርጅት፡ ኢትዮ ፕሪሚየም ትሬዲንግ አ.ማ.\n'
                              '• ስልክ፡ 0952161601 / +251 952 161601\n'
                              '• ኢሜይል፡ sales@ethiopremiumtrading.com\n'
                              '• አድራሻ፡ ኬንያ ጎዳና፣ ምንጣፍ ተራ / አሜሪካን ግቢ፣ አዲስ ከተማ፣ አዲስ አበባ፣ ኢትዮጵያ'
                            : 'Our services are directed strictly to contractors, developers, and commercial buyers. We do not intentionally collect data from children under 13.\n\n'
                              '• Entity: Ethio Premium Trading S.C.\n'
                              '• Customer Helpline: +251 952 161601 / 0952161601\n'
                              '• Email: sales@ethiopremiumtrading.com\n'
                              '• Physical Address: Kenya Street, Mintaf Tera / American Gibi, Addis Ketema, Addis Ababa, Ethiopia',
                        isDark: isDark,
                        isAm: isAm,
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

  Widget _metaRow(BuildContext context, String label, String value, bool isDark, bool isAm) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 170,
            child: Text(
              '$label:',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contentBlock(
    BuildContext context, {
    required String title,
    required String content,
    required bool isDark,
    required bool isAm,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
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
          Text(
            title,
            style: AppTheme.headingFont(
              context,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              isAmharic: isAm,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: AppTheme.bodyFont(
              context,
              fontSize: 14,
              height: 1.65,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
              isAmharic: isAm,
            ),
          ),
        ],
      ),
    );
  }
}
