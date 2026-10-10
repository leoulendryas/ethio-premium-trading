import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../providers/app_state.dart';
import '../services/branch_service.dart';
import '../services/contact_service.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/social_links_bar.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();

  bool _isSending = false;
  bool _isSuccess = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSendMessage() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSending = true);

    await ContactService.sendMessage(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      message: _messageController.text.trim(),
    );

    if (mounted) {
      setState(() {
        _isSending = false;
        _isSuccess = true;
      });
    }
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final cleanPhone = phoneNumber.replaceAll(RegExp(r'[^0-9+]'), '');
    final uri = Uri.parse('tel:$cleanPhone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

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
    final isDesktop = screenWidth >= 1024;
    final isApp = appState.isMobileAppMode;

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: isAm ? 'ያግኙን' : 'Contact & Dispatch',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
            )
          : const AppHeader(activeRoute: '/contact'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/contact'),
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
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          appState.tr('contactTitle'),
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          appState.tr('contactIntro'),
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

            // Content: Form & Info Block
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 14 : 20),
                vertical: isApp ? 16 : 40,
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
                              child: _contactForm(context, appState, isDark, isAm),
                            ),
                            const SizedBox(width: 40),
                            Expanded(
                              flex: 5,
                              child: _contactInfoBlock(context, appState, isDark, isAm),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            _contactForm(context, appState, isDark, isAm),
                            const SizedBox(height: 32),
                            _contactInfoBlock(context, appState, isDark, isAm),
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

  Widget _contactForm(BuildContext context, AppState appState, bool isDark, bool isAm) {
    if (_isSuccess) {
      return Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          border: Border.all(color: AppColors.redPrimary, width: 1.5),
        ),
        child: Column(
          children: [
            const Icon(Icons.mark_email_read, size: 54, color: AppColors.redPrimary),
            const SizedBox(height: 20),
            Text(
              appState.tr('messageSent'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _isSuccess = false;
                  _nameController.clear();
                  _emailController.clear();
                  _phoneController.clear();
                  _messageController.clear();
                });
              },
              child: Text(isAm ? 'ሌላ መልእክት ላክ' : 'Send Another Inquiry'),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isAm ? 'መልእክትዎን ይጻፉልን' : 'Send Us an Inquiry',
              style: AppTheme.headingFont(context, fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 20),

            // Name
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: '${appState.tr('fullName')} *',
                prefixIcon: const Icon(Icons.person_outline, size: 20),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
            ),
            const SizedBox(height: 16),

            // Email & Phone
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: '${appState.tr('emailAddress')} *',
                      prefixIcon: const Icon(Icons.email_outlined, size: 20),
                    ),
                    validator: (v) =>
                        (v == null || !v.contains('@')) ? 'Please enter valid email' : null,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: '${appState.tr('phoneNumber')} *',
                      prefixIcon: const Icon(Icons.phone_outlined, size: 20),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().length < 9) ? 'Please enter phone' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Message
            TextFormField(
              controller: _messageController,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: '${appState.tr('message')} *',
                hintText: isAm ? 'ስለ ዕቃ ፍላጎትዎ ወይም ጥያቄዎ እዚህ ይጻፉ...' : 'Describe your project or product inquiry...',
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Please enter your message' : null,
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSending ? null : _handleSendMessage,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
                child: _isSending
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : Text(
                        appState.tr('sendMessage'),
                        style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactInfoBlock(BuildContext context, AppState appState, bool isDark, bool isAm) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            appState.tr('mainHeadquarters'),
            style: AppTheme.headingFont(context, fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 20),

          _infoTile(
            Icons.location_on,
            isAm ? 'ዋና መሥሪያ ቤትና ዴፖ' : 'Headquarters & Depot',
            appState.tr('hqAddress'),
            isDark,
            onTap: () => _openMapUrl(BranchService.appleMapsUrl),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => _openMapUrl(BranchService.appleMapsUrl),
                icon: const Icon(Icons.map, size: 14),
                label: Text(appState.tr('openInAppleMaps'), style: const TextStyle(fontSize: 11)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  visualDensity: VisualDensity.compact,
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => _openMapUrl(BranchService.googleMapsUrl),
                icon: const Icon(Icons.open_in_new, size: 14),
                label: Text(appState.tr('openInGoogleMaps'), style: const TextStyle(fontSize: 11)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _phoneNumbersBlock(
            isAm ? 'የቀጥታ ስልክ መስመሮች' : 'Direct Dispatch Hotlines',
            ['0952161601', '0969163200', '0952160103'],
            isDark,
          ),
          const SizedBox(height: 16),

          _infoTile(
            Icons.email,
            isAm ? 'የሽያጭ ኢሜይል' : 'Commercial Sales Email',
            'sales@ethiopremiumtrading.com',
            isDark,
          ),
          const SizedBox(height: 16),

          _infoTile(
            Icons.access_time,
            isAm ? 'የስራ ሰዓት' : 'Operational Hours',
            appState.tr('workingHours'),
            isDark,
          ),

          const SizedBox(height: 28),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 20),

          Text(
            isAm ? 'ማህበራዊ ገጾች' : 'Connect on Social Channels',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          SocialLinksBar(showLabels: true, isDark: isDark),
        ],
      ),
    );
  }

  Widget _infoTile(IconData icon, String title, String value, bool isDark, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.redPrimary),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    decoration: onTap != null ? TextDecoration.underline : null,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _phoneNumbersBlock(String title, List<String> numbers, bool isDark) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.phone, size: 20, color: AppColors.redPrimary),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              const SizedBox(height: 6),
              ...numbers.map((phone) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: InkWell(
                    onTap: () => _makePhoneCall(phone),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          phone,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.call, size: 14, color: AppColors.redPrimary),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }


}
