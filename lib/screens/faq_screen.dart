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

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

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
              title: isAm ? 'ተደጋጋሚ ጥያቄዎች' : 'FAQ & Knowledge Hub',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
            )
          : const AppHeader(activeRoute: '/faq'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/faq'),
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
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appState.tr('faqTitle'),
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          appState.tr('faqSubtitle'),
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

            // FAQ Accordion Groups
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 14 : 20),
                vertical: isApp ? 16 : 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Group 1: Ordering & Minimums
                      SectionHeading(
                        title: appState.tr('faqTopicOrdering'),
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _accordionItem(
                        context,
                        title: isAm ? 'በትንሹ ምን ያህል ማዘዝ እችላለሁ?' : 'What are the minimum order quantities (MOQ)?',
                        content: isAm
                            ? 'ለሲሚንቶ ዝቅተኛው ትዕዛዝ 20 ኩንታል ሲሆን፤ ለሕንፃ ብረት ደግሞ 1 ቶን ነው። ለትናንሽ ማጠናቀቂያ ዕቃዎች ግን ያለ ምንም ዝቅተኛ ገደብ ማዘዝ ይቻላል።'
                            : 'For Ordinary Portland Cement and PPC, our standard delivery minimum is 20 quintals. For deformed rebar, the minimum delivery is 1 ton. Finishing tiles and small equipment can be ordered in any retail or carton quantity.',
                        isDark: isDark,
                      ),
                      _accordionItem(
                        context,
                        title: isAm ? 'ለትላልቅ ትዕዛዞች የጅምላ ዋጋ ማግኘት እችላለሁ?' : 'Can I get a quote for a bulk or government project order?',
                        content: isAm
                            ? 'አዎ — የ"ዋጋ ጠይቅ" (Request a Quote) ገጻችንን በመጠቀም የፕሮጀክትዎን መጠንና የዕቃዎች ዝርዝር ያስገቡ። በ24 ሰዓት ውስጥ የፋብሪካ ቅናሽ የተካተተበት ዝርዝር ፕሮፎርማ ይላክልዎታል።'
                            : 'Yes — please use our "Request a Quote" portal. Our commercial estimators generate stamped proforma invoices with tier discounts for developers, contractors (GC-1 through GC-5), and civil infrastructure projects.',
                        isDark: isDark,
                      ),

                      const SizedBox(height: 40),

                      // Group 2: Delivery & Logistics
                      SectionHeading(
                        title: appState.tr('faqTopicDelivery'),
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _accordionItem(
                        context,
                        title: isAm ? 'የትራንስፖርት አቅርቦታችሁ የትኞቹን አካባቢዎች ይሸፍናል?' : 'What geographic areas do you deliver to in Ethiopia?',
                        content: isAm
                            ? 'በአሁኑ ወቅት በመላው አዲስ አበባ (ቦሌ፣ የካ፣ አቃቂ ቃሊቲ፣ ልደታ፣ ንፋስ ስልክ ወዘተ) እንዲሁም በዙሪያዋ ላሉ ከተሞች (ደብረ ዘይት፣ ሰበታ፣ ቡራዩ) ቀጥታ እናደርሳለን። ለክልል ፕሮጀክቶችም በሀዋሳ መጋዘናችን በኩል እናጓጉዛለን።'
                            : 'We provide direct site delivery to all sub-cities in Addis Ababa (Bole, Yeka, Nifas Silk, Akaki Kality, Kolfe, etc.) and surrounding Oromia special zones (Bishoftu, Sebeta, Burayu). Regional dispatches are coordinated via our Kality heavy logistics hub and Hawassa depot.',
                        isDark: isDark,
                      ),
                      _accordionItem(
                        context,
                        title: isAm ? 'እቃው ወደ ሳይት ለመድረስ ምን ያህል ጊዜ ይወስዳል?' : 'What is the standard delivery timeframe after payment?',
                        content: isAm
                            ? 'በአዲስ አበባ ውስጥ ያሉ ትዕዛዞች ከ12 እስከ 24 ሰዓታት ባለው ጊዜ ውስጥ ይደርሳሉ። የአስቸኳይ ጊዜ ሳይት ፍላጎት ካለ በቀጥታ በስልክ በመደወል ፈጣን ጭነት ማስያዝ ይቻላል።'
                            : 'Orders confirmed before 12:00 PM are typically dispatched same-day or next-morning within 12 to 24 hours. Emergency pours and urgent continuous-shift materials can be scheduled via our 24/7 hotline.',
                        isDark: isDark,
                      ),
                      _accordionItem(
                        context,
                        title: isAm ? 'ማውረጃ ክሬን (Crane) አብሮ ይመጣል?' : 'Do trucks include crane unloading on site?',
                        content: isAm
                            ? 'አዎ፣ በትዕዛዝ ማጠቃለያ ገጽ ላይ "የማውረጃ ማስታወሻ" የሚለውን በመሙላት የክሬን መኪና መጠየቅ ይችላሉ።'
                            : 'Yes. When placing an order or quote, specify heavy crane unloading in the site notes, and we will dispatch crane-equipped flatbeds to safely offload rebar bundles and cement pallets.',
                        isDark: isDark,
                      ),

                      const SizedBox(height: 40),

                      // Group 3: Payments, Verify.ET & Security
                      SectionHeading(
                        title: isAm ? 'የባንክ ክፍያ፣ Verify.ET እና ደህንነት' : 'Bank Transfers, Verify.ET & Payment Security',
                        isAmharic: isAm,
                        isDark: isDark,
                      ),
                      _accordionItem(
                        context,
                        title: isAm ? 'ምን ዓይነት የክፍያ አማራጮችን ትቀበላላችሁ?' : 'What payment methods do you accept?',
                        content: isAm
                            ? 'ወደ "Ethio Premium Trading PLC" በቴሌብር (0952161601) ወይም በኢትዮጵያ ንግድ ባንክ - CBE (1000798561859)፣ እንዲሁም በአቢሲኒያና አዋሽ ባንክ በኩል ቀጥታ የባንክ እና የሞባይል ክፍያዎችን እንቀበላለን።'
                            : 'We accept direct payments to Ethio Premium Trading PLC via Telebirr (0952161601), Commercial Bank of Ethiopia - CBE (1000798561859), Bank of Abyssinia, and Awash Bank, with fast verification.',
                        isDark: isDark,
                      ),
                      _accordionItem(
                        context,
                        title: isAm ? 'የባንክ ክፍያ በVerify.ET እንዴት ይረጋገጣል?' : 'How does instant bank transfer verification via Verify.ET work?',
                        content: isAm
                            ? 'በሞባይል ባንኪንግ ወይም በቅርንጫፍ ወደ ኢትዮ ፕሪሚየም ትሬዲንግ የባንክ ሂሳብ ገንዘብ ካስገቡ በኋላ፣ የደረሰኝ ቁጥሩን (Receipt ID / FT Reference) በቼክአውት ገጽ ላይ ያስገባሉ። የVerify.ET ኤፒአይ ከባንኩ ጋር በመገናኘት የክፍያውን መጠን፣ የላኪውንና የተቀባዩን ሂሳብ በቅጽበት በማመሳከር ትዕዛዝዎን ያጸድቃል፤ ምንም ዓይነት የእጅ ማጣራት መጠበቅ አያስፈልግም።'
                            : 'After initiating a transfer from your mobile banking or bank app to Ethio Premium Trading’s corporate accounts, simply enter your Receipt ID or FT Reference number during checkout. Verify.ET communicates directly with the Ethiopian bank’s verification gateway, confirms settlement into our account, validates the ETB amount, and instantly marks your order as paid.',
                        isDark: isDark,
                      ),
                      _accordionItem(
                        context,
                        title: isAm ? 'የታክስ ደረሰኝ (VAT Receipt) ይሰጣል?' : 'Do all orders include official VAT invoices and receipts?',
                        content: isAm
                            ? 'በእርግጥ! ሁሉም ዋጋዎቻችን የ15% የተጨማሪ እሴት ታክስ (VAT) ያካተቱ ሲሆን ሕጋዊ የገቢዎች ደረሰኝ ከዕቃው ጋር ይላካል።'
                            : 'Absolutely. Every purchase includes an official Ethiopian Ministry of Revenues VAT (15%) tax invoice and dispatch manifest accompanying the driver.',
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

  Widget _accordionItem(
    BuildContext context, {
    required String title,
    required String content,
    required bool isDark,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          collapsedIconColor: AppColors.redPrimary,
          iconColor: AppColors.redPrimary,
          title: Text(
            title,
            style: AppTheme.headingFont(
              context,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              child: Text(
                content,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
