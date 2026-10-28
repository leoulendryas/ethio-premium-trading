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
          children: [
            // Top Header Banner for Web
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.redPrimary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            isAm
                                ? 'የጉግል ፕሌይ ስቶር እና የዌብሳይት ህጋዊ ማሟያ'
                                : 'Google Play & Website Compliance Policy',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: AppColors.redPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          isAm ? 'የግላዊነት እና የደህንነት ፖሊሲ' : 'Privacy & User Data Policy',
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isAm
                              ? 'ለኢትዮ ፕሪሚየም ትሬዲንግ አንድሮይድ መተግበሪያ (com.ethiopremium.ethio_premium_trading) እና ድረ-ገጽ'
                              : 'For Ethio Premium Trading Android App (com.ethiopremium.ethio_premium_trading) & Website',
                          style: TextStyle(
                            fontSize: 14,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            // Content Area
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 16 : 24),
                vertical: isApp ? 16 : 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Identification card
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 24),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : AppColors.lightCard,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.verified_user_outlined, color: AppColors.redPrimary, size: 24),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    isAm ? 'ህጋዊ መረጃ እና ተፈጻሚነት' : 'Application Identification',
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _metaRow(isAm ? 'ድርጅት' : 'Entity', 'Ethio Premium Trading S.C.', isDark),
                            _metaRow(isAm ? 'የመተግበሪያ ስም' : 'Application', 'Ethio Premium Trading', isDark),
                            _metaRow(isAm ? 'የአንድሮይድ መለያ (Package Name)' : 'Package Name', 'com.ethiopremium.ethio_premium_trading', isDark),
                            _metaRow(isAm ? 'የተከለሰው ቀን' : 'Last Updated', 'October 28, 2026', isDark),
                            _metaRow(isAm ? 'ዋና ድረ-ገጽ' : 'Website', 'https://ethiopremiumtrading.com', isDark),
                          ],
                        ),
                      ),

                      // Section 1: Intro
                      SectionHeading(
                        title: isAm ? '1. መግቢያ እና ዓላማ' : '1. Overview & Scope',
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _contentBlock(
                        context,
                        title: isAm ? 'የፖሊሲው አስፈላጊነት' : 'Commitment to User Privacy',
                        content: isAm
                            ? 'ኢትዮ ፕሪሚየም ትሬዲንግ አ.ማ. የደንበኞቹን፣ የኮንትራክተሮችንና የመተግበሪያ ተጠቃሚዎችን የግል መረጃ በአግባቡ የመጠበቅ ከፍተኛ ኃላፊነት አለበት። ይህ ፖሊሲ በአንድሮይድ መተግበሪያችን (com.ethiopremium.ethio_premium_trading) እና በድረ-ገጻችን በኩል የሚሰበሰቡ መረጃዎችን፣ አጠቃቀማቸውንና ጥበቃቸውን ያብራራል።'
                            : 'Ethio Premium Trading S.C. operates the web platform and the Android mobile application (com.ethiopremium.ethio_premium_trading). We are strictly committed to safeguarding the privacy, identity, and commercial confidentiality of our customers, builders, contractors, and project managers.',
                        isDark: isDark,
                      ),

                      // Section 2: Data Collected
                      const SizedBox(height: 16),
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
                      ),

                      // Section 3: Device Permissions
                      const SizedBox(height: 16),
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
                      ),

                      // Section 4: Data Retention and Deletion
                      const SizedBox(height: 16),
                      SectionHeading(
                        title: isAm ? '4. መረጃን የመሰረዝ መብት (Data Deletion)' : '4. Data Retention & User Deletion Rights',
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : const Color(0xFFFFF7F6),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.redPrimary.withValues(alpha: 0.4)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.delete_forever, color: AppColors.redPrimary, size: 22),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    isAm
                                        ? 'የጉግል ፕሌይ ስቶር የተጠቃሚ መረጃ መሰረዝ መመሪያ'
                                        : 'Google Play User Data Deletion Compliance',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                      color: AppColors.redPrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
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
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.6,
                                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                              ),
                            ),
                            const SizedBox(height: 14),
                            ElevatedButton.icon(
                              onPressed: () => _launchUrl('mailto:sales@ethiopremiumtrading.com?subject=Data%20Deletion%20Request'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.redPrimary,
                                foregroundColor: AppColors.pureWhite,
                                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                              ),
                              icon: const Icon(Icons.mail_outline, size: 18),
                              label: Text(isAm ? 'የመረጃ መሰረዝ ጥያቄ በኢሜይል ላክ' : 'Send Data Deletion Request Email'),
                            ),
                          ],
                        ),
                      ),

                      // Section 5: Third Party Sharing
                      const SizedBox(height: 16),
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
                      ),

                      // Section 6: Children's Privacy & Contact
                      const SizedBox(height: 16),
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

  Widget _metaRow(String label, String value, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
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
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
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
