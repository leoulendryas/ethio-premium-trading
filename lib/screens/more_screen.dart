import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/verify_et_standalone_dialog.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri.parse('tel:$cleanPhone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _openWhatsApp() async {
    final uri = Uri.parse('https://wa.me/251952161601?text=Hello%20Ethio%20Premium%20Trading,%20I%20have%20an%20inquiry%20regarding%20construction%20materials.');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;

    return Scaffold(
      appBar: AppMobileHeader(
        title: isAm ? 'ተጨማሪ እና አገልግሎቶች' : 'Hub & Services',
        showSearch: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        children: [
          // 1. Brand Profile Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.redPrimary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Image.asset(
                    AppAssets.logo,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Text(
                        'EPT',
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          color: AppColors.pureWhite,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isAm ? 'ኢትዮ ፕሪሚየም ትሬዲንግ' : 'Ethio Premium Trading PLC',
                        style: AppTheme.headingFont(
                          context,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                          isAmharic: isAm,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isAm
                            ? 'የኮንስትራክሽን ዕቃዎች ቀጥታ አቅራቢ'
                            : 'Prime Commercial Construction Supply Hub',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Settings Section: Theme and Language Toggles
          _sectionTitle(isAm ? 'ቅንብሮች እና ምርጫዎች' : 'SETTINGS & PREFERENCES', isDark),
          const SizedBox(height: 8),

          // 1. Theme Mode Toggle (Dark / Light)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightSurface,
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
              leading: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                  border: Border.all(
                    color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                  ),
                ),
                child: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  size: 20,
                  color: AppColors.redPrimary,
                ),
              ),
              title: Text(
                isAm ? 'የገጽታ ቀለም (ጥቁር / ነጭ)' : 'Theme (Dark / Light Mode)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                ),
              ),
              subtitle: Text(
                isAm
                    ? (isDark ? 'ጥቁር ገጽታ (Dark Mode) በርቷል' : 'ነጭ ገጽታ (Light Mode) በርቷል')
                    : (isDark ? 'Dark Mode active' : 'Light Mode active'),
                style: TextStyle(
                  fontSize: 11.5,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              trailing: Switch(
                value: isDark,
                activeThumbColor: AppColors.redPrimary,
                onChanged: (_) => appState.toggleTheme(),
              ),
              onTap: () => appState.toggleTheme(),
            ),
          ),

          // 2. Language Toggle (English / Amharic)
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : AppColors.lightSurface,
              border: Border.all(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
              leading: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                  border: Border.all(
                    color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
                  ),
                ),
                child: const Icon(Icons.language, size: 20, color: AppColors.redPrimary),
              ),
              title: Text(
                isAm ? 'ቋንቋ (Language)' : 'Language (ቋንቋ)',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                ),
              ),
              subtitle: Text(
                isAm ? 'አማርኛ (Amharic) ተመርጧል' : 'English (እንግሊዝኛ) selected',
                style: TextStyle(
                  fontSize: 11.5,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              trailing: InkWell(
                onTap: () => appState.toggleLanguage(),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.redPrimary.withValues(alpha: 0.15),
                    border: Border.all(color: AppColors.redPrimary),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    isAm ? 'አማ -> EN' : 'EN -> አማ',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: AppColors.redPrimary,
                    ),
                  ),
                ),
              ),
              onTap: () => appState.toggleLanguage(),
            ),
          ),
          const SizedBox(height: 20),

          // Section 1: Depots & Operations
          _sectionTitle(isAm ? 'ስርጭት እና ማረጋገጫ' : 'DEPOTS & VERIFICATION', isDark),
          const SizedBox(height: 8),
          _menuTile(
            context,
            icon: Icons.location_on_outlined,
            title: isAm ? 'ቅርንጫፎች እና መጋዘኖች' : 'Branches & Distribution Depots',
            subtitle: isAm ? 'ቦሌ፣ መርካቶ፣ ቃሊቲ እና ሐዋሳ' : 'Bole HQ, Merkato, Kality & Hawassa',
            onTap: () => Navigator.of(context).pushNamed('/branches'),
            isDark: isDark,
          ),
          _menuTile(
            context,
            icon: Icons.photo_library_outlined,
            title: isAm ? 'የስራዎችና የጭነት ጋለሪ' : 'Operations & Fleet Gallery',
            subtitle: isAm ? 'የመጋዘን ክምችትና የከባድ መኪኖች ስርጭት' : 'Warehouse stockyards, deliveries & site fleet',
            onTap: () => Navigator.of(context).pushNamed('/gallery'),
            isDark: isDark,
          ),
          _menuTile(
            context,
            icon: Icons.verified_outlined,
            title: isAm ? 'የባንክ ደረሰኝ በVerify.ET አረጋግጥ' : 'Verify Bank Receipt (Verify.ET)',
            subtitle: isAm ? 'የቴሌብርና የኢትዮጵያ ንግድ ባንክ ክፍያ ማረጋገጫ' : 'Instant CBE & Telebirr transaction validator',
            onTap: () => VerifyEtStandaloneDialog.show(context),
            isDark: isDark,
            trailingWidget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              color: AppColors.redPrimary.withValues(alpha: 0.15),
              child: const Text(
                'LIVE',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.redPrimary),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Section 2: Customer Support & Dispatch
          _sectionTitle(isAm ? 'ደንበኞች አገልግሎት እና ድጋፍ' : 'SUPPORT & DISPATCH', isDark),
          const SizedBox(height: 8),
          _menuTile(
            context,
            icon: Icons.phone_in_talk_outlined,
            title: isAm ? 'ቀጥታ የሳይት ጭነት መስመሮች' : 'Direct Site Dispatch Hotlines',
            subtitle: '0952161601 / 0969163200 / 0952160103',
            onTap: () => _makePhoneCall('+251952161601'),
            isDark: isDark,
          ),
          _menuTile(
            context,
            icon: Icons.chat_bubble_outline,
            title: isAm ? 'የዋትስአፕ ፈጣን መልእክት' : 'WhatsApp Logistics Chat',
            subtitle: isAm ? 'ከጭነትና ስርጭት ቡድን ጋር በዋትስአፕ ይገናኙ' : 'Chat directly with dispatch coordinators',
            onTap: _openWhatsApp,
            isDark: isDark,
          ),
          _menuTile(
            context,
            icon: Icons.help_outline,
            title: isAm ? 'ተደጋጋሚ ጥያቄዎች (FAQ)' : 'Frequently Asked Questions',
            subtitle: isAm ? 'የትዕዛዝ፣ የክፍያ፣ የትራንስፖርትና የጥራት መመሪያዎች' : 'Ordering, delivery rates, lab certs & payments',
            onTap: () => Navigator.of(context).pushNamed('/faq'),
            isDark: isDark,
          ),
          _menuTile(
            context,
            icon: Icons.mail_outline,
            title: isAm ? 'መልእክት ወይም ጥያቄ ይላኩ' : 'Send Project Inquiry',
            subtitle: isAm ? 'የጽሁፍ መልእክት ያድርሱን' : 'Submit custom contact request',
            onTap: () => Navigator.of(context).pushNamed('/contact'),
            isDark: isDark,
          ),
          const SizedBox(height: 20),

          // Section 3: Corporate & Legal
          _sectionTitle(isAm ? 'ስለ እኛ እና ሕጋዊ መረጃ' : 'COMPANY & LEGAL', isDark),
          const SizedBox(height: 8),
          _menuTile(
            context,
            icon: Icons.info_outline,
            title: isAm ? 'ስለ ኢትዮ ፕሪሚየም ትሬዲንግ' : 'About Ethio Premium Trading',
            subtitle: isAm ? 'ታሪካችን፣ የጥራት ፍተሻና የፋብሪካ ሰርተፊኬቶች' : 'Company story, factory partnerships & lab testing',
            onTap: () => Navigator.of(context).pushNamed('/about'),
            isDark: isDark,
          ),
          _menuTile(
            context,
            icon: Icons.gavel_outlined,
            title: isAm ? 'የአገልግሎት ውል እና የጥራት ዋስትና' : 'Terms of Service & Quality',
            subtitle: isAm ? 'ሕጋዊ መመሪያዎችና የኮንትራት ደንቦች' : 'Commercial supply terms and quality inspection',
            onTap: () => Navigator.of(context).pushNamed('/legal'),
            isDark: isDark,
          ),
          _menuTile(
            context,
            icon: Icons.privacy_tip_outlined,
            title: isAm ? 'የግላዊነት ፖሊሲ (Play Store)' : 'Privacy Policy (Play Store)',
            subtitle: isAm ? 'የውሂብ አያያዝ፣ የደህንነት እና የመረጃ ጥበቃ ደንቦች' : 'Data collection, user privacy & Play Store compliance',
            onTap: () => Navigator.of(context).pushNamed('/privacy'),
            isDark: isDark,
          ),
          _menuTile(
            context,
            icon: Icons.admin_panel_settings_outlined,
            title: isAm ? 'የአስተዳዳሪ ፖርታል (ሰራተኞች)' : 'Staff Management Portal',
            subtitle: isAm ? 'ዋጋዎችንና የዕቃዎች ክምችት ማስተካከያ' : 'Internal catalog updates & pricing controls',
            onTap: () => Navigator.of(context).pushNamed('/manage'),
            isDark: isDark,
          ),
          const SizedBox(height: 28),

          // App build footer
          Center(
            child: Column(
              children: [
                Text(
                  'Ethio Premium Trading Mobile v1.0.0',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isAm ? 'አዲስ አበባ፣ ኢትዮጵያ' : 'Addis Ababa, Ethiopia',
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
    );
  }

  Widget _sectionTitle(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.1,
          color: AppColors.redPrimary,
        ),
      ),
    );
  }

  Widget _menuTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool isDark,
    Widget? trailingWidget,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
        leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
            border: Border.all(
              color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
            ),
          ),
          child: Icon(icon, size: 20, color: AppColors.redPrimary),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 11.5,
            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
          ),
        ),
        trailing: trailingWidget ??
            Icon(
              Icons.chevron_right,
              size: 20,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
        onTap: onTap,
      ),
    );
  }
}
