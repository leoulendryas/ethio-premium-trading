import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_assets.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/order.dart';
import '../providers/app_state.dart';
import '../widgets/app_drawer.dart';
import '../widgets/app_footer.dart';
import '../widgets/app_header.dart';

class OrderConfirmationScreen extends StatelessWidget {
  final Order? order;

  const OrderConfirmationScreen({super.key, this.order});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final isDark = appState.isDarkMode;
    final isAm = appState.isAmharic;
    final screenWidth = MediaQuery.of(context).size.width;
    final currencyFormatter = NumberFormat('#,##0.00', 'en_US');

    final effectiveOrder = order ??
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

    return Scaffold(
      appBar: const AppHeader(activeRoute: '/'),
      endDrawer: const AppDrawer(activeRoute: '/'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth > 1200 ? 60 : 20,
                vertical: 60,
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

                        // Success Badge
                        Container(
                          width: 72,
                          height: 72,
                          decoration: const BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.rectangle,
                          ),
                          child: const Icon(Icons.check, color: Colors.white, size: 44),
                        ),
                        const SizedBox(height: 24),

                        Text(
                          appState.tr('orderConfirmed'),
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            isAmharic: isAm,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          appState.tr('orderThankYou'),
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
                                    effectiveOrder.isBankVerified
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
                                      color: effectiveOrder.isBankVerified ? AppColors.redPrimary : AppColors.chapaGreen,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                              if (effectiveOrder.isBankVerified || effectiveOrder.verificationProvider == 'Verify.ET') ...[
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
                        const SizedBox(height: 28),

                        // Recap Info
                        _detailRow(isAm ? 'የደንበኛ ስም:' : 'Customer Name:', effectiveOrder.customerName, isDark),
                        _detailRow(isAm ? 'ስልክ ቁጥር:' : 'Phone Number:', effectiveOrder.phone, isDark),
                        _detailRow(isAm ? 'የማድረሻ ቦታ:' : 'Delivery Location:', '${effectiveOrder.deliveryAddress}, ${effectiveOrder.city}', isDark),
                        _detailRow(isAm ? 'የክፍያ ዘዴ:' : 'Payment Method:', effectiveOrder.paymentMethod, isDark),
                        if (effectiveOrder.bankName != null)
                          _detailRow(isAm ? 'የከፈሉበት ባንክ:' : 'Issuing Bank:', effectiveOrder.bankName!, isDark),
                        if (effectiveOrder.verifyEtRequestId != null)
                          _detailRow('Verify.ET Request ID:', effectiveOrder.verifyEtRequestId!, isDark),
                        _detailRow(
                          isAm ? 'አጠቃላይ የተከፈለ:' : 'Total Amount Paid:',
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
                                          : 'Tax Invoice & Receipt generated for order ${effectiveOrder.orderNumber}.',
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
                              onPressed: () => Navigator.of(context).pushReplacementNamed('/products'),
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
            const AppFooter(),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value, bool isDark, {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? AppColors.textMutedDark : AppColors.lightTextSecondary,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: highlight ? 16 : 13,
              fontWeight: highlight ? FontWeight.w900 : FontWeight.w700,
              color: highlight ? AppColors.redPrimary : null,
            ),
          ),
        ],
      ),
    );
  }
}
