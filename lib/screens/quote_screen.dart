import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/quote_request.dart';
import '../providers/app_state.dart';
import '../services/quote_service.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({super.key});

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _companyController = TextEditingController();
  final _quantityController = TextEditingController();
  final _messageController = TextEditingController();

  String _selectedProjectType = 'Commercial & Mixed-Use';
  String _preferredContact = 'Direct Phone Call';
  bool _isSubmitting = false;
  QuoteRequest? _submittedQuote;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _companyController.dispose();
    _quantityController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final quote = await QuoteService.submitQuote(
      fullName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      company: _companyController.text.trim(),
      projectType: _selectedProjectType,
      quantityScale: _quantityController.text.trim(),
      preferredContact: _preferredContact,
      message: _messageController.text.trim(),
    );

    if (mounted) {
      setState(() {
        _isSubmitting = false;
        _submittedQuote = quote;
      });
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
              title: isAm ? 'የዋጋ መጠየቂያ (RFQ)' : 'Request a Quote',
              showSearch: false,
              showLogo: !Navigator.of(context).canPop(),
              showBackButton: Navigator.of(context).canPop(),
            )
          : const AppHeader(activeRoute: '/quote'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/quote'),
      bottomNavigationBar: isApp && _submittedQuote == null
          ? Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : Colors.white,
                border: Border(
                  top: BorderSide(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _handleSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redPrimary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : Text(
                            appState.tr('submitQuote'),
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                  ),
                ),
              ),
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Page Header (Website vs App)
            if (isApp)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : AppColors.lightSurface,
                    border: Border(
                      left: const BorderSide(color: AppColors.redPrimary, width: 3),
                      top: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      right: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      bottom: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isAm ? 'የኮንትራክተሮች የጅምላ ዋጋ መጠየቂያ (RFQ)' : 'Commercial Project Estimate (BoQ)',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: isDark ? AppColors.pureWhite : AppColors.lightTextPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isAm
                            ? 'ቀጥታ የፋብሪካ ዋጋ እና የሳይት ትራንስፖርት ስሌት በደቂቃዎች ውስጥ ይደርስዎታል'
                            : 'Direct wholesale pricing and site logistics calculations dispatched to your site team',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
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
                          appState.tr('quoteTitle'),
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          appState.tr('quoteIntro'),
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

            // Form or Confirmation Area
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 16 : 20),
                vertical: isApp ? 14 : 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: _submittedQuote != null
                      ? _confirmationCard(context, appState, isDark, isAm)
                      : isDesktop
                          ? Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 7,
                                  child: _formCard(context, appState, isDark, isAm),
                                ),
                                const SizedBox(width: 40),
                                Expanded(
                                  flex: 4,
                                  child: _sidebarBenefits(context, appState, isDark, isAm),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                _formCard(context, appState, isDark, isAm),
                                const SizedBox(height: 32),
                                _sidebarBenefits(context, appState, isDark, isAm),
                              ],
                            ),
                ),
              ),
            ),

            if (!isApp)
              const AppFooter()
            else
              const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  Widget _formCard(BuildContext context, AppState appState, bool isDark, bool isAm) {
    return Container(
      padding: EdgeInsets.all(appState.isMobileAppMode ? 16 : 32),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Full Name & Phone
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: '${appState.tr('fullName')} *',
                      prefixIcon: const Icon(Icons.person_outline, size: 20),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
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

            // Email & Company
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
                    controller: _companyController,
                    decoration: InputDecoration(
                      labelText: appState.tr('companyOptional'),
                      prefixIcon: const Icon(Icons.business_outlined, size: 20),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Project Type Dropdown
            Text(
              appState.tr('projectType'),
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  value: _selectedProjectType,
                  dropdownColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
                  items: [
                    DropdownMenuItem(
                      value: 'Commercial & Mixed-Use',
                      child: Text(appState.tr('projectTypeCommercial')),
                    ),
                    DropdownMenuItem(
                      value: 'Residential Construction',
                      child: Text(appState.tr('projectTypeResidential')),
                    ),
                    DropdownMenuItem(
                      value: 'Infrastructure & Civil Works',
                      child: Text(appState.tr('projectTypeInfrastructure')),
                    ),
                    DropdownMenuItem(
                      value: 'Renovation & Interior Fit-Out',
                      child: Text(appState.tr('projectTypeRenovation')),
                    ),
                    DropdownMenuItem(
                      value: 'Other Industrial Project',
                      child: Text(appState.tr('projectTypeOther')),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedProjectType = v);
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Quantity / Scale
            TextFormField(
              controller: _quantityController,
              decoration: InputDecoration(
                labelText: '${appState.tr('quantityScale')} *',
                prefixIcon: const Icon(Icons.scale_outlined, size: 20),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Please specify estimated scale' : null,
            ),
            const SizedBox(height: 20),

            // Preferred Contact Method
            Text(
              appState.tr('preferredContactMethod'),
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _contactChoiceChip('Direct Phone Call', appState.tr('contactPhone')),
                _contactChoiceChip('Email with Formal PDF Quote', appState.tr('contactEmail')),
                _contactChoiceChip('Telegram / WhatsApp', appState.tr('contactTelegram')),
              ],
            ),
            const SizedBox(height: 20),

            // Message / Notes
            TextFormField(
              controller: _messageController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: appState.tr('additionalDetails'),
                hintText: isAm
                    ? 'የሚያስፈልጉትን የብረት መጠን፣ የሲሚንቶ ብዛት ወይም ሌሎች ዝርዝሮችን እዚህ ይጻፉ...'
                    : 'List specific rebar diameters, cement quantities, or paste BOQ summary...',
              ),
            ),
            const SizedBox(height: 32),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _handleSubmit,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : Text(
                        appState.tr('sendQuoteRequest'),
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactChoiceChip(String id, String label) {
    final isSelected = _preferredContact == id;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: AppColors.redPrimary,
      backgroundColor: Colors.transparent,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      labelStyle: TextStyle(
        fontSize: 12,
        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
        color: isSelected ? Colors.white : null,
      ),
      onSelected: (_) => setState(() => _preferredContact = id),
    );
  }

  Widget _confirmationCard(BuildContext context, AppState appState, bool isDark, bool isAm) {
    final quote = _submittedQuote!;

    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: AppColors.redPrimary, width: 1.5),
      ),
      child: Column(
        children: [
          const Icon(Icons.check_circle, size: 64, color: AppColors.redPrimary),
          const SizedBox(height: 20),
          Text(
            appState.tr('quoteSuccessTitle'),
            style: AppTheme.headingFont(context, fontSize: 26, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 12),
          Text(
            appState.tr('quoteSuccessDesc', params: {'id': quote.id}),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, height: 1.6),
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(16),
            color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
            child: Text(
              '${isAm ? "የጥያቄ መለያ ቁጥር:" : "Reference ID:"} ${quote.id}  ·  ${isAm ? "ሁኔታ:" : "Status:"} ${quote.status}',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _submittedQuote = null;
                _quantityController.clear();
                _messageController.clear();
              });
            },
            child: Text(appState.tr('quoteNewRequest')),
          ),
        ],
      ),
    );
  }

  Widget _sidebarBenefits(BuildContext context, AppState appState, bool isDark, bool isAm) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAm ? 'የጅምላ ዋጋ ጥቅሞች' : 'VOLUME ORDER BENEFITS',
            style: AppTheme.headingFont(
              context,
              fontSize: 14,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
              color: AppColors.redPrimary,
            ),
          ),
          const SizedBox(height: 20),
          _benefitRow(
            Icons.speed,
            isAm ? '24 ሰዓት ምላሽ' : '24-Hour Estimator Response',
            isAm ? 'ዝርዝር የዋጋ ዝርዝር በኢሜይል ወይም በስልክ' : 'Formal stamped proforma invoices with ECAE certifications.',
            isDark,
          ),
          const SizedBox(height: 18),
          _benefitRow(
            Icons.discount_outlined,
            isAm ? 'ቀጥታ የፋብሪካ ቅናሽ' : 'Direct Mill Discounts',
            isAm ? 'ለትላልቅ ትዕዛዞች የሚሰጥ ልዩ የጅምላ ዋጋ' : 'Tiered pricing directly negotiated with Dangote, Derba and steel mills.',
            isDark,
          ),
          const SizedBox(height: 18),
          _benefitRow(
            Icons.local_shipping,
            isAm ? 'የተቀናጀ የትራንስፖርት ድጋፍ' : 'Dedicated Fleet Logistics',
            isAm ? 'ክሬን ባላቸው የከባድ መኪናዎች እስከ ሳይት ድረስ' : 'Coordinated 40-ton trailer drops with crane unloading anywhere in Addis.',
            isDark,
          ),
        ],
      ),
    );
  }

  Widget _benefitRow(IconData icon, String title, String desc, bool isDark) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: AppColors.redPrimary),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                desc,
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
