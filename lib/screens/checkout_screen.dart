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
import '../widgets/chapa_payment_dialog.dart';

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

  void _triggerChapaPayment(AppState appState) {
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
      builder: (ctx) => ChapaPaymentDialog(
        totalAmount: appState.total,
        customerName: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        onPaymentSuccess: (txRef, method) {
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
            paymentMethod: method,
            paymentReference: txRef,
            createdAt: DateTime.now(),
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

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth >= 1024;
    final currencyFormatter = NumberFormat('#,##0.00', 'en_US');

    if (appState.cartItems.isEmpty) {
      return Scaffold(
        appBar: const AppHeader(activeRoute: '/cart'),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(appState.tr('cartEmpty')),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pushReplacementNamed('/products'),
                child: Text(appState.tr('continueShopping')),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: const AppHeader(activeRoute: '/cart'),
      endDrawer: const AppDrawer(activeRoute: '/cart'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Page Header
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
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 40,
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
                            // Right: Summary & Chapa button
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

            const AppFooter(),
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
            appState.tr('paymentMethod'),
            style: AppTheme.headingFont(
              context,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),

          // Chapa Badge Banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.chapaGreen.withValues(alpha: 0.12),
              border: Border.all(color: AppColors.chapaGreen.withValues(alpha: 0.4)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  color: AppColors.chapaGreen,
                  child: const Text(
                    'CHAPA',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    appState.tr('chapaDescription'),
                    style: const TextStyle(fontSize: 11, height: 1.4),
                  ),
                ),
              ],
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
          const SizedBox(height: 10),
          _summaryRow(
            appState.tr('siteDelivery'),
            appState.deliveryFee == 0
                ? (isAm ? 'ነጻ' : 'FREE')
                : '${formatter.format(appState.deliveryFee)} ETB',
            isDark,
          ),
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

          // Pay with Chapa Button
          ElevatedButton(
            onPressed: () => _triggerChapaPayment(appState),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.chapaGreen,
              padding: const EdgeInsets.symmetric(vertical: 20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.payment, size: 20, color: Colors.white),
                const SizedBox(width: 10),
                Text(
                  appState.tr('payWithChapa'),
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
