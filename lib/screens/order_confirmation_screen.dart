import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/order.dart';
import '../providers/app_state.dart';
import '../services/verify_et_service.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';
import '../widgets/app_mobile_header.dart';
import '../widgets/verify_et_payment_dialog.dart';

class OrderConfirmationScreen extends StatefulWidget {
  final Order? order;

  const OrderConfirmationScreen({super.key, this.order});

  @override
  State<OrderConfirmationScreen> createState() => _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen> {
  Order? _currentOrder;

  @override
  void initState() {
    super.initState();
    _currentOrder = widget.order;
  }

  void _triggerVerifyEt(Order effectiveOrder, AppState appState) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => VerifyEtPaymentDialog(
        totalAmount: effectiveOrder.total,
        customerName: effectiveOrder.customerName,
        email: effectiveOrder.email,
        phone: effectiveOrder.phone,
        onVerificationSuccess: (result) {
          final bankInfo = VerifyEtService.getBank(result.bank ?? 'cbe');
          final bankTitle = bankInfo?.nameEn ?? (result.bank?.toUpperCase() ?? 'Ethiopian Bank');

          setState(() {
            _currentOrder = effectiveOrder.copyWith(
              isBankVerified: true,
              status: 'Payment Verified & Confirmed',
              paymentMethod: 'Bank Transfer ($bankTitle)',
              paymentReference: result.reference ?? effectiveOrder.paymentReference,
              bankName: bankTitle,
              verificationProvider: 'Verify.ET',
              verifyEtRequestId: result.requestId,
            );
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                appState.isAmharic
                    ? 'ክፍያዎ በVerify.ET በተሳካ ሁኔታ ተረጋግጧል!'
                    : 'Payment verified successfully via Verify.ET!',
              ),
              backgroundColor: AppColors.success,
              duration: const Duration(seconds: 3),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
            ),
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
    final currencyFormatter = NumberFormat('#,##0.00', 'en_US');

    final effectiveOrder = _currentOrder ??
        widget.order ??
        Order(
          orderNumber: 'EP-98214',
          customerName: 'Ato Solomon Mengistu',
          phone: '+251 952 161 601',
          email: 'customer@ethiopremiumtrading.com',
          deliveryAddress: 'Bole Atlas, Project Site 12',
          city: 'Addis Ababa',
          items: [],
          subtotal: 145000.0,
          deliveryFee: 0.0,
          vat: 21750.0,
          total: 166750.0,
          paymentMethod: 'Telebirr (0952161601) / CBE (1000798561859)',
          paymentReference: 'PENDING-EP-98214',
          createdAt: DateTime.now(),
        );

    final isVerified = effectiveOrder.isBankVerified;
    final isApp = appState.isMobileAppMode;

    return Scaffold(
      appBar: isApp
          ? AppMobileHeader(
              title: isAm ? 'የትዕዛዝ ማረጋገጫ' : 'Order Confirmation',
              showSearch: false,
              showLogo: false,
              showBackButton: true,
              onBackTap: () {
                appState.setMobileTab(0);
                Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
              },
            )
          : const AppHeader(activeRoute: '/'),
      endDrawer: isApp ? null : const AppDrawer(activeRoute: '/'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : (isApp ? 14 : 20),
                vertical: isApp ? 20 : 60,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 800),
                  child: Container(
                    padding: EdgeInsets.all(screenWidth > 600 ? 40 : 24),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : AppColors.lightCard,
                      border: Border.all(
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Official Company Brand Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: AppColors.redPrimary,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Image.asset(
                                AppAssets.logo,
                                width: 32,
                                height: 32,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              isAm ? 'ኢትዮ ፕሪሚየም ትሬዲንግ' : 'ETHIO PREMIUM TRADING',
                              style: AppTheme.headingFont(
                                context,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                isAmharic: isAm,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Success / Status Badge
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            color: isVerified ? AppColors.success : AppColors.redPrimary,
                            shape: BoxShape.rectangle,
                          ),
                          child: Icon(
                            isVerified ? Icons.check : Icons.hourglass_top,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 24),

                        Text(
                          isVerified
                              ? appState.tr('orderConfirmed')
                              : (isAm ? 'ትዕዛዝዎ ተመዝግቧል!' : 'Order Placed Successfully!'),
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          isVerified
                              ? appState.tr('orderThankYou')
                              : (isAm
                                  ? 'እናመሰግናለን! ዕቃዎችዎ ከጭነት መጋዘን ወዲያውኑ እንዲነሱ ከዚህ በታች በቴሌብር ወይም በCBE ክፍያዎን ይፈጽሙ።'
                                  : 'Thank you for your order! To initiate site dispatch, please complete payment using Telebirr or CBE below.'),
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Order & Payment Reference Banner
                        Container(
                          padding: const EdgeInsets.all(20),
                          color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    appState.tr('orderNumber'),
                                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    effectiveOrder.orderNumber,
                                    style: AppTheme.headingFont(
                                      context,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.redPrimary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    isVerified
                                        ? (isAm ? 'የባንክ ደረሰኝ ቁጥር' : 'Bank Receipt / Reference')
                                        : appState.tr('paymentRef'),
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                    ),
                                  ),
                                  Text(
                                    effectiveOrder.paymentReference,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontFamily: 'monospace',
                                      color: isVerified ? AppColors.success : AppColors.redPrimary,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                              if (isVerified || effectiveOrder.verificationProvider == 'Verify.ET') ...[
                                const SizedBox(height: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  color: AppColors.success.withValues(alpha: 0.12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.verified, size: 14, color: AppColors.success),
                                      const SizedBox(width: 6),
                                      Text(
                                        isAm
                                            ? 'በVerify.ET የባንክ አሰራር በቅጽበት የተረጋገጠ ክፍያ'
                                            : 'Verified by Verify.ET · Ethiopian Bank API Engine',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.success,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),

                        // Pay After Checkout Instructions Card
                        if (!isVerified) ...[
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkSurface : AppColors.lightBackground,
                              border: Border.all(
                                color: AppColors.redPrimary,
                                width: 1.5,
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.account_balance_wallet,
                                      color: AppColors.redPrimary,
                                      size: 22,
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        isAm
                                            ? 'ከትዕዛዝ በኋላ ክፍያ የሚፈጽሙበት መመሪያ'
                                            : 'Payment Instructions (Pay After Checkout)',
                                        style: AppTheme.headingFont(
                                          context,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w900,
                                          isAmharic: isAm,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  isAm
                                      ? 'ጭነት ከመጋዘን እንዲነሳ አጠቃላይ ክፍያውን (${currencyFormatter.format(effectiveOrder.total)} ብር) ከዚህ በታች ያሉትን የኩባንያውን ይፋዊ የክፍያ አማራጮች በመጠቀም ይክፈሉ፡'
                                      : 'To dispatch materials to your project site, please settle the order total of ${currencyFormatter.format(effectiveOrder.total)} ETB using either of our corporate options:',
                                  style: TextStyle(
                                    fontSize: 12,
                                    height: 1.4,
                                    color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // Option 1: Telebirr
                                _paymentAccountCard(
                                  context: context,
                                  isDark: isDark,
                                  isAm: isAm,
                                  badgeLabel: 'TELEBIRR',
                                  badgeColor: AppColors.telebirrBlue,
                                  title: isAm ? 'ቴሌብር (Telebirr)' : 'Telebirr Mobile Payment',
                                  accountNumber: '0952161601',
                                  accountName: 'Ethio Premium Trading PLC',
                                  instruction: isAm
                                      ? 'ወደ 0952161601 ያስተላልፉ። በማስታወሻ (Remark) ላይ የትዕዛዝ ቁጥር #${effectiveOrder.orderNumber} ያስገቡ።'
                                      : 'Transfer to 0952161601. Enter Order #${effectiveOrder.orderNumber} in your transfer remark/reason.',
                                ),
                                const SizedBox(height: 12),

                                // Option 2: Commercial Bank of Ethiopia (CBE)
                                _paymentAccountCard(
                                  context: context,
                                  isDark: isDark,
                                  isAm: isAm,
                                  badgeLabel: 'CBE',
                                  badgeColor: AppColors.cbeBirrPurple,
                                  title: isAm
                                      ? 'የኢትዮጵያ ንግድ ባንክ (CBE)'
                                      : 'Commercial Bank of Ethiopia (CBE)',
                                  accountNumber: '1000798561859',
                                  accountName: 'Ethio Premium Trading PLC',
                                  instruction: isAm
                                      ? 'ወደ ሂሳብ ቁጥር 1000798561859 ያስገቡ። በማስታወሻ ላይ የትዕዛዝ ቁጥር #${effectiveOrder.orderNumber} ያስገቡ።'
                                      : 'Deposit/Transfer to account 1000798561859. Use Order #${effectiveOrder.orderNumber} in the description.',
                                ),
                                const SizedBox(height: 16),

                                // Instant Verify.ET Button
                                ElevatedButton.icon(
                                  onPressed: () => _triggerVerifyEt(effectiveOrder, appState),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.redPrimary,
                                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                                  ),
                                  icon: const Icon(Icons.verified, size: 18, color: Colors.white),
                                  label: Text(
                                    isAm
                                        ? 'የከፈሉበትን ደረሰኝ በVerify.ET አረጋግጥ'
                                        : 'Verify Bank Receipt via Verify.ET',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 13,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],

                        const SizedBox(height: 28),

                        // Recap Info
                        _detailRow(isAm ? 'የደንበኛ ስም:' : 'Customer Name:', effectiveOrder.customerName, isDark),
                        _detailRow(isAm ? 'ስልክ ቁጥር:' : 'Phone Number:', effectiveOrder.phone, isDark),
                        _detailRow(
                          isAm ? 'የማድረሻ ቦታ:' : 'Delivery Location:',
                          '${effectiveOrder.deliveryAddress}, ${effectiveOrder.city}',
                          isDark,
                        ),
                        _detailRow(isAm ? 'የክፍያ ዘዴ:' : 'Payment Method:', effectiveOrder.paymentMethod, isDark),
                        if (effectiveOrder.bankName != null)
                          _detailRow(isAm ? 'የከፈሉበት ባንክ:' : 'Issuing Bank:', effectiveOrder.bankName!, isDark),
                        if (effectiveOrder.verifyEtRequestId != null)
                          _detailRow('Verify.ET Request ID:', effectiveOrder.verifyEtRequestId!, isDark),
                        _detailRow(
                          isAm ? 'የትዕዛዝ ሁኔታ:' : 'Order Status:',
                          effectiveOrder.status,
                          isDark,
                        ),
                        _detailRow(
                          isAm
                              ? (isVerified ? 'አጠቃላይ የተከፈለ:' : 'አጠቃላይ የሚከፈል:')
                              : (isVerified ? 'Total Amount Paid:' : 'Total Amount Due:'),
                          '${currencyFormatter.format(effectiveOrder.total)} ETB',
                          isDark,
                          highlight: true,
                        ),

                        const SizedBox(height: 36),

                        // Buttons
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          alignment: WrapAlignment.center,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      isAm
                                          ? 'የታክስ ደረሰኝ (Tax Invoice) ተዘጋጅቷል'
                                          : 'Tax Invoice & BOQ receipt generated for order ${effectiveOrder.orderNumber}.',
                                    ),
                                    backgroundColor: AppColors.redPrimary,
                                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.download, size: 18),
                              label: Text(appState.tr('downloadReceipt')),
                            ),
                            ElevatedButton.icon(
                              onPressed: () {
                                if (isApp) {
                                  appState.setMobileTab(1);
                                  Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
                                } else {
                                  Navigator.of(context).pushReplacementNamed('/products');
                                }
                              },
                              icon: const Icon(Icons.storefront, size: 18),
                              label: Text(appState.tr('continueShopping')),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (!isApp)
              const AppFooter()
            else
              const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _paymentAccountCard({
    required BuildContext context,
    required bool isDark,
    required bool isAm,
    required String badgeLabel,
    required Color badgeColor,
    required String title,
    required String accountNumber,
    required String accountName,
    required String instruction,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightSurface,
        border: Border.all(
          color: isDark ? AppColors.darkBorderLight : AppColors.lightBorder,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                color: badgeColor,
                child: Text(
                  badgeLabel,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 10,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: accountNumber));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isAm
                            ? '$badgeLabel ($accountNumber) ወደ ቅንጥብ ሰሌዳ ተገልብጧል'
                            : '$badgeLabel ($accountNumber) copied to clipboard!',
                      ),
                      backgroundColor: AppColors.redPrimary,
                      duration: const Duration(seconds: 2),
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  visualDensity: VisualDensity.compact,
                ),
                icon: const Icon(Icons.copy, size: 14),
                label: Text(
                  isAm ? 'ገልብጥ' : 'Copy',
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                isAm ? 'የሂሳብ ቁጥር / ስልክ: ' : 'Account / Phone: ',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              SelectableText(
                accountNumber,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  fontFamily: 'monospace',
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                isAm ? 'የሂሳብ ስም: ' : 'Account Holder: ',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
                ),
              ),
              Text(
                accountName,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            instruction,
            style: TextStyle(
              fontSize: 11,
              height: 1.3,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value, bool isDark, {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: highlight ? 16 : 13,
                fontWeight: highlight ? FontWeight.w900 : FontWeight.w700,
                color: highlight ? AppColors.redPrimary : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
