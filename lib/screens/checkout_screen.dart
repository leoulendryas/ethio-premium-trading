import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/order.dart';
import '../providers/app_state.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../services/verify_et_service.dart';
import '../widgets/verify_et_payment_dialog.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController(text: 'Addis Ababa (Bole)');
  final _notesController = TextEditingController();
  String _selectedPaymentGateway = 'direct_transfer'; // 'direct_transfer' or 'verify_et'

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _triggerVerifyEtPayment(AppState appState) {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            appState.isAmharic
                ? 'እባክዎ መረጃዎችን በትክክል ይሙሉ'
                : 'Please complete all required delivery details before proceeding to payment.',
          ),
          backgroundColor: AppColors.redPrimary,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => VerifyEtPaymentDialog(
        totalAmount: appState.total,
        customerName: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        onVerificationSuccess: (result) {
          final orderNumber = 'EP-${Random().nextInt(89999) + 10000}';
          final bankInfo = VerifyEtService.getBank(result.bank ?? 'cbe');
          final bankTitle = bankInfo?.nameEn ?? (result.bank?.toUpperCase() ?? 'Ethiopian Bank');

          final order = Order(
            orderNumber: orderNumber,
            customerName: _nameController.text.trim(),
            phone: _phoneController.text.trim(),
            email: _emailController.text.trim(),
            deliveryAddress: _addressController.text.trim(),
            city: _cityController.text.trim(),
            deliveryNotes: _notesController.text.trim(),
            items: List.from(appState.cartItems),
            subtotal: appState.subtotal,
            deliveryFee: appState.deliveryFee,
            vat: appState.vat,
            total: appState.total,
            paymentMethod: 'Bank Transfer ($bankTitle)',
            paymentReference: result.reference ?? 'VERIFY-ET-REF',
            createdAt: DateTime.now(),
            verificationProvider: 'Verify.ET',
            bankName: bankTitle,
            verifyEtRequestId: result.requestId,
            isBankVerified: true,
          );

          appState.clearCart();

          Navigator.of(context).pushReplacementNamed(
            '/order-confirmation',
            arguments: order,
          );
        },
      ),
    );
  }

  void _triggerDirectPayment(AppState appState) {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            appState.isAmharic
                ? 'እባክዎ መረጃዎችን በትክክል ይሙሉ'
                : 'Please complete all required delivery details before proceeding to payment.',
          ),
          backgroundColor: AppColors.redPrimary,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
      );
      return;
    }

    final orderNumber = 'EP-${Random().nextInt(89999) + 10000}';
    final order = Order(
      orderNumber: orderNumber,
      customerName: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      deliveryAddress: _addressController.text.trim(),
      city: _cityController.text.trim(),
      deliveryNotes: _notesController.text.trim(),
      items: List.from(appState.cartItems),
      subtotal: appState.subtotal,
      deliveryFee: appState.deliveryFee,
      vat: appState.vat,
      total: appState.total,
      paymentMethod: 'Telebirr (0952161601) / CBE (1000798561859)',
      paymentReference: 'PENDING-$orderNumber',
      createdAt: DateTime.now(),
      status: 'Awaiting Settlement',
      bankName: 'Telebirr / Commercial Bank of Ethiopia',
      verificationProvider: 'Direct Corporate Transfer',
      isBankVerified: false,
    );

    appState.clearCart();

    Navigator.of(context).pushReplacementNamed(
      '/order-confirmation',
      arguments: order,
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final currencyFormatter = NumberFormat('#,##0.00', 'en_US');

    final isApp = appState.isMobileAppMode;

    if (appState.cartItems.isEmpty) {
      return Scaffold(
        appBar: isApp
            ? AppMobileHeader(
                title: appState.tr('cartEmpty'),
                showSearch: false,
                showLogo: false,
                showBackButton: true,
              )
            : const AppHeader(activeRoute: '/cart'),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(appState.tr('cartEmpty')),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  if (isApp) {
                    appState.setMobileTab(1);
                    Navigator.of(context).maybePop();
                  } else {
                    Navigator.of(context).pushReplacementNamed('/products');
                  }
                },
                child: Text(appState.tr('continueShopping')),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: isAm ? 'የትዕዛዝ ክፍያ' : 'Checkout & Settlement',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
            )
          : const AppHeader(activeRoute: '/cart'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/cart'),
      bottomNavigationBar: isApp && appState.cartItems.isNotEmpty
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
                    onPressed: () => _triggerDirectPayment(appState),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redPrimary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                    child: Text(
                      appState.tr('placeOrder'),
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
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Text(
                      appState.tr('checkoutTitle'),
                      style: AppTheme.headingFont(
                        context,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        isAmharic: isAm,
                      ),
                    ),
                  ),
                ),
              ),

            // Form + Order Summary
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 16 : 20),
                vertical: isApp ? 16 : 40,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: isDesktop
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left: Delivery form
                            Expanded(
                              flex: 7,
                              child: _deliveryForm(context, isDark, isAm, appState),
                            ),
                            const SizedBox(width: 40),
                            // Right: Summary & Payment button
                            Expanded(
                              flex: 5,
                              child: _checkoutSummaryCard(
                                context,
                                appState,
                                isDark,
                                isAm,
                                currencyFormatter,
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            _deliveryForm(context, isDark, isAm, appState),
                            const SizedBox(height: 32),
                            _checkoutSummaryCard(
                              context,
                              appState,
                              isDark,
                              isAm,
                              currencyFormatter,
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

  Widget _deliveryForm(
    BuildContext context,
    bool isDark,
    bool isAm,
    AppState appState,
  ) {
    return Container(
      padding: const EdgeInsets.all(28),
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
              appState.tr('deliveryDetails'),
              style: AppTheme.headingFont(
                context,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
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
                  (v == null || v.trim().isEmpty) ? 'Please enter full name' : null,
            ),
            const SizedBox(height: 16),

            // Phone & Email Row
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: '${appState.tr('phoneNumber')} *',
                      prefixIcon: const Icon(Icons.phone_outlined, size: 20),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().length < 9) ? 'Enter valid Ethiopian phone' : null,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: '${appState.tr('emailAddress')} *',
                      prefixIcon: const Icon(Icons.email_outlined, size: 20),
                    ),
                    validator: (v) =>
                        (v == null || !v.contains('@')) ? 'Enter valid email' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // City & Address
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _cityController,
                    decoration: InputDecoration(
                      labelText: '${appState.tr('city')} *',
                      prefixIcon: const Icon(Icons.location_city, size: 20),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Please enter city' : null,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    controller: _addressController,
                    decoration: InputDecoration(
                      labelText: '${appState.tr('deliveryAddress')} *',
                      prefixIcon: const Icon(Icons.pin_drop_outlined, size: 20),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Please enter site address' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Notes
            TextFormField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: appState.tr('deliveryNotes'),
                hintText: isAm
                    ? 'ለምሳሌ፡ ክሬን ማውረጃ ዝግጁ ነው፣ መኪና ወደ ሳይት የሚገባበት ሰፊ መንገድ አለ...'
                    : 'e.g. Heavy crane on site, road access notes for 40-ton trailer...',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _checkoutSummaryCard(
    BuildContext context,
    AppState appState,
    bool isDark,
    bool isAm,
    NumberFormat formatter,
  ) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            isAm ? '2. የክፍያ አማራጭ ይምረጡ' : '2. Select Payment Method',
            style: AppTheme.headingFont(
              context,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),

          // Payment Option 1: Telebirr & CBE Transfer (Pay After Checkout)
          InkWell(
            onTap: () {
              setState(() {
                _selectedPaymentGateway = 'direct_transfer';
              });
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _selectedPaymentGateway == 'direct_transfer'
                    ? AppColors.redPrimary.withValues(alpha: 0.08)
                    : (isDark ? AppColors.darkSurface : AppColors.lightBackground),
                border: Border.all(
                  color: _selectedPaymentGateway == 'direct_transfer'
                      ? AppColors.redPrimary
                      : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                  width: _selectedPaymentGateway == 'direct_transfer' ? 1.5 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        color: AppColors.telebirrBlue,
                        child: const Text(
                          'TELEBIRR',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 10,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        color: AppColors.cbeBirrPurple,
                        child: const Text(
                          'CBE',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 10,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          isAm ? 'ቴሌብርና CBE (ከትዕዛዝ በኋላ ይክፈሉ)' : 'Telebirr & CBE (Pay After Checkout)',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                        ),
                      ),
                      Icon(
                        _selectedPaymentGateway == 'direct_transfer'
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: _selectedPaymentGateway == 'direct_transfer'
                            ? AppColors.redPrimary
                            : (isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
                        size: 18,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isAm
                        ? 'ትዕዛዝዎን ያረጋግጡ። በቴሌብር (0952161601) ወይም በንግድ ባንክ CBE (1000798561859) ወደ "Ethio Premium Trading PLC" ከትዕዛዝ በኋላ በቀጥታ መክፈል ይችላሉ።'
                        : 'Submit your order now. You can settle via Telebirr (0952161601) or CBE (1000798561859) directly to "Ethio Premium Trading PLC" after checkout.',
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.4,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Payment Option 2: Verify.ET Bank Transfer
          InkWell(
            onTap: () {
              setState(() {
                _selectedPaymentGateway = 'verify_et';
              });
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _selectedPaymentGateway == 'verify_et'
                    ? AppColors.redPrimary.withValues(alpha: 0.08)
                    : (isDark ? AppColors.darkSurface : AppColors.lightBackground),
                border: Border.all(
                  color: _selectedPaymentGateway == 'verify_et'
                      ? AppColors.redPrimary
                      : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                  width: _selectedPaymentGateway == 'verify_et' ? 1.5 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        color: AppColors.redPrimary,
                        child: const Text(
                          'VERIFY.ET',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 10,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          isAm ? 'የባንክ ደረሰኝ በVerify.ET አረጋግጥ' : 'Instant Bank Verification (Verify.ET)',
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                        ),
                      ),
                      Icon(
                        _selectedPaymentGateway == 'verify_et'
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: _selectedPaymentGateway == 'verify_et'
                            ? AppColors.redPrimary
                            : (isDark ? AppColors.darkBorderLight : AppColors.lightBorder),
                        size: 18,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isAm
                        ? 'በCBE፣ አቢሲኒያ (BOA)፣ ቴሌብር፣ አዋሽ ወይም ዳሸን በቀጥታ አስገብተው የደረሰኝ ቁጥሩን በVerify.ET በቅጽበት ያረጋግጡ።'
                        : 'Transfer to Ethio Premium Trading CBE, BOA, Telebirr, or Awash accounts and verify your receipt automatically via Verify.ET.',
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.4,
                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Items summary
          Text(
            '${appState.cartCount} ${isAm ? "ዕቃዎች በትዕዛዝዎ ውስጥ" : "materials in order"}',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ...appState.cartItems.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '${item.quantity}x ${item.product.getName(appState.currentLanguage)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                      ),
                    ),
                  ),
                  Text(
                    '${formatter.format(item.totalPrice)} ETB',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 16),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 16),

          _summaryRow(appState.tr('subtotal'), '${formatter.format(appState.subtotal)} ETB', isDark),
          const SizedBox(height: 10),
          _summaryRow(appState.tr('estimatedVat'), '${formatter.format(appState.vat)} ETB', isDark),
          const SizedBox(height: 16),
          Divider(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                appState.tr('total'),
                style: AppTheme.headingFont(context, fontSize: 18, fontWeight: FontWeight.w900),
              ),
              Text(
                '${formatter.format(appState.total)} ETB',
                style: AppTheme.headingFont(
                  context,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: AppColors.redPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Dynamic Pay / Verify Button based on selected payment method
          if (_selectedPaymentGateway == 'verify_et')
            ElevatedButton(
              onPressed: () => _triggerVerifyEtPayment(appState),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redPrimary,
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.verified, size: 20, color: Colors.white),
                  const SizedBox(width: 10),
                  Text(
                    isAm ? 'የባንክ ደረሰኝ በVerify.ET አረጋግጥ' : 'Verify Bank Transfer (Verify.ET)',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            )
          else
            ElevatedButton(
              onPressed: () => _triggerDirectPayment(appState),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redPrimary,
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle_outline, size: 20, color: Colors.white),
                  const SizedBox(width: 10),
                  Text(
                    isAm
                        ? 'ትዕዛዝ አረጋግጥ (በቴሌብር ወይም በCBE ይክፈሉ)'
                        : 'Complete Order (Pay via Telebirr / CBE)',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
